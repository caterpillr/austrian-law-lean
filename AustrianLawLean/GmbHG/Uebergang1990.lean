import AustrianLawLean.GmbHG.Gesellschaftsvertrag4
import AustrianLawLean.UGB.KonzernabschlussPflicht
import AustrianLawLean.UGB.PassivpostenWertansaetze
import AustrianLawLean.UGB.AbschlusspruefungPflichtBestellung
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Übergangsbestimmungen aus BGBl. Nr. 475/1990 (Art. 10 und 11 GmbHG)

Art. 10 und 11 des Rechnungslegungsgesetzes (BGBl. Nr. 475/1990) regeln den Übergang zum neuen Bilanzrecht. Das Modul rechnet: die erste Anwendung auf Geschäftsjahre, die nach dem 31. Dezember 1991 beginnen, und die freiwillige frühere Anwendung ‚nur insgesamt‘ (Art. 11 Abs 1, Art. 10 Abs 11); die Verteilung des Fehlbetrags bei Abfertigungsrückstellungen über fünf Jahre und bei Pensionsrückstellungen über längstens zwanzig Jahre samt Angabe unter der Bilanz und Unterschiedsbetrag als aktivem Rechnungsabgrenzungsposten (Abs 1 bis 4); den Ausweis zweifelhafter Rücklagen und die Auflösung der am frühesten gebildeten Bestände zuerst (Abs 5); die unversteuerten Rücklagen (Abs 6); die Vorjahreszahlen (Abs 7); die Größenordnungen des Konzernabschlusses in Schilling und den Beginn der Kennzahlen des § 246 HGB (Abs 8 und 9); die Abschlussprüfung früher prüfungspflichtiger Gesellschaften (Abs 10); Buchwerte im Anlagenspiegel (Abs 12); den bisherigen Wertansatz (Abs 13) und den Vorrang des Gesetzes vor widersprechenden Gesellschaftsverträgen (Abs 14). Es vergleicht Abs 1 mit § 211 UGB (`UGB.PassivpostenWertansaetze`), Abs 8 mit § 246 UGB (`UGB.KonzernabschlussPflicht`), Abs 10 mit § 268 UGB (`UGB.AbschlusspruefungPflichtBestellung`) und Abs 14 mit § 4 Abs 2 GmbHG (`GmbHG.Gesellschaftsvertrag4`).

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): Art. 10 (`NOR12160175`), Art. 11 (`NOR12160176`).

Zitate:
* **Art. 10 GmbHG (BGBl. Nr. 475/1990):**
  * Art 10 Abs 1 Satz 1: „Das für Abfertigungsverpflichtungen gemäß § 211 Abs. 2 HGB vorgeschriebene Ausmaß ist gleichmäßig verteilt über fünf Jahre nach dem Inkrafttreten zu erreichen; eine vorzeitige Anpassung an das vorgeschriebene Ausmaß ist zulässig.“
  * Art 10 Abs 1 Satz 2: „Dies ist sinngemäß auf Rückstellungen für ähnliche Verpflichtungen anzuwenden, die bei Inkrafttreten dies es Bundesgesetzes nachzuholen sind.“
  * Art 10 Abs 2 Satz 1: „Die gemäß § 211 Abs. 2 HGB gebotene Rückstellung für laufende Pensionen und Anwartschaften auf Pensionen ist ab dem ersten Jahr der Anwendung dieses Bundesgesetzes zu ermitteln.“
  * Art 10 Abs 2 Satz 2: „Kann dieser Betrag nur mit Unverhältnismäßigem Aufwand ermittelt werden, so ist er unter Beachtung des Grundsatzes der Vorsicht (§ 201 Abs. 1 Z 4 HGB) durch Schätzung zu bestimmen.“
  * Art 10 Abs 3 Satz 1: „Der Fehlbetrag, der sich bei der erstmaligen Anwendung des § 211 Abs. 2 HGB zu Beginn des Geschäftsjahres gegenüber der im vorausgehenden Jahresabschluß ausgewiesenen Rückstellung ergibt, ist über längstens zwanzig Jahre gleichmäßig verteilt nachzuholen.“
  * Art 10 Abs 3 Satz 2: „In jedem Jahresabschluß ist unter der Bilanz der Fehlbetrag auf die gebotene Rückstellung gesondert anzugeben und im Anhang zu erläutern.“
  * Art 10 Abs 4 Satz 1: „Es ist zulässig, die gemäß § 211 Abs. 2 HGB gebotene Rückstellung für laufende Pensionen und Anwartschaften vor Ablauf der Übergangsfrist voll in die Bilanz einzustellen.“
  * Art 10 Abs 4 Satz 2: „In diesem Fall kann in der Bilanz unter den aktiven Rechnungsabgrenzungsposten der sich gegenüber der nach Abs. 3 gebotenen Rückstellung in den einzelnen Jahren ergebende Unterschiedsbetrag gesondert ausgewiesen werden.“
  * Art 10 Abs 4 Satz 3: „Dieser Betrag ist im Anhang zu erläutern.“
  * Art 10 Abs 5 Satz 1: „Rücklagen, die bei Inkrafttreten des Gesetzes nicht zweifelsfrei den Gewinn- oder Kapitalrücklagen zuzuordnen sind, sind im Rahmen der Kapitalrücklagen auszuweisen.“
  * Art 10 Abs 5 Satz 2: „Bei der Zuordnung von Rücklagenauflösungsbeträgen ist vom Grundsatz auszugehen, daß diese aus den Rücklagenbeständen, die am frühesten gebildet wurden, stammen.“
  * Art 10 Abs 6 Satz 1: „Der Stand der unversteuerten Rücklagen gemäß § 205 HGB ist von Kapitalgesellschaften im Zeitpunkt der erstmaligen Anwendung dieses Bundesgesetzes für die Anlagenzugänge der letzten sieben Geschäftsjahre genau und für die Zugänge der vorher liegenden Jahre näherungsweise zu bestimmen.“
  * Art 10 Abs 6 Satz 2: „Die übrigen Kaufleute brauchen die unversteuerten Rücklagen gemäß § 205 HGB erst für die ab der erstmaligen Anwendung dieses Bundesgesetzes getätigten Anlagenzugänge auszuweisen.“
  * Art 10 Abs 7: „Die Vorjahreszahlen brauchen bei der erstmaligen Anwendung nicht angegeben zu werden.“
  * Art 10 Abs 8 Satz 1: „Für das nach dem 31. Dezember 1993 beginnende Geschäftsjahr sind als Kennzahlen im Sinne des § 246 Abs. 1 HGB die folgenden Größenordnungen wirksam, wenn die für die beiden vorhergehenden Jahre erstellten Jahresabschlüsse zumindest zwei der drei in § 246 HGB angeführten Merkmale enthalten:“
  * Art 10 Abs 8 Z 1: „gemäß Z 1500 Millionen Schilling Bilanzsummen, 1 Milliarde Schilling Umsatzerlöse, 1000 Arbeitnehmer,“
  * Art 10 Abs 8 Z 2: „gemäß Z 2420 Millionen Schilling Bilanzsummen, 840 Millionen Schilling Umsatzerlöse, 1 000 Arbeitnehmer.“
  * Art 10 Abs 9: „Die Kennzahlen des § 246 Abs. 1 HGB sind erstmalig auf das nach dem 31.12.1995 beginnende Geschäftsjahr anzuwenden, wenn die für die beiden vorhergehenden Jahre erstellten Jahresabschlüsse zumindest zwei der drei in § 246 HGB angeführten Merkmale enthalten.“
  * Art 10 Abs 10 Satz 1: „Gesellschaften mit beschränkter Haftung, deren Jahresabschluß vor Inkrafttreten dieses Bundesgesetzes gemäß § 23 GmbHG und den §§ 134 ff. AktG 1965 prüfungspflichtig war, haben die Vorschriften über die Prüfung des Jahresabschlusses und dessen Offenlegung erstmals auf das nach dem 31. Dezember 1991 beginnende Geschäftsjahr anzuwenden, wenn sie in den beiden vorhergehenden Jahren auf der Grundlage der gemäß §§ 129 ff. AktG 1965 erstellten Jahresabschlüsse zumindest zwei der drei im § 221 HGB angeführten Merkmale überschritten haben.“
  * Art 10 Abs 10 Satz 2: „Unter den gleichen Voraussetzungen ist § 278 HGB bei kleinen Aktiengesellschaften bereits bei erstmaliger Anwendung dieser Vorschriften gültig.“
  * Art 10 Abs 11: „Die neuen Vorschriften können auch schon auf ein früheres Geschäftsjahr angewendet werden, jedoch nur insgesamt.“
  * Art 10 Abs 12 Satz 1: „Sind bei der erstmaligen Anwendung des § 226 Abs. 1 HGB über die Darstellung der Entwicklung des Anlagevermögens die Anschaffungs- oder Herstellungskosten eines Vermögensgegenstands des Anlagevermögens nicht ohne unverhältnismäßige Kosten oder Verzögerungen feststellbar, so dürfen die Buchwerte dieser Vermögensgegenstände aus dem Jahresabschluß des vorhergehenden Geschäftsjahrs als ursprüngliche Anschaffungs- oder Herstellungskosten übernommen und fortgeführt werden.“
  * Art 10 Abs 12 Satz 2: „Der erste Satz darf entsprechend auf die Darstellung des Postens … Aufwendungen für das Ingangsetzen Erweitern und Umstellen eines Betriebes … angewendet werden.“
  * Art 10 Abs 12 Satz 3: „Kapitalgesellschaften müssen die Anwendung des ersten und zweiten Satzes im Anhang angeben.“
  * Art 10 Abs 13: „Der bisherige Wertansatz darf für die am Übergangsstichtag bestehenden Vermögensgegenstände und Schulden beibehalten werden.“
  * Art 10 Abs 14: „Widersprechen Bestimmungen von Satzungen und Gesellschaftsverträgen zwingenden Bestimmungen dieses Bundesgesetzes, so gelten ab Inkrafttreten dieses Bundesgesetzes die gesetzlichen Bestimmungen.“
* **Art. 11 GmbHG (BGBl. Nr. 475/1990):**
  * Art 11 Abs 1: „Die Vorschriften dieses Bundesgesetzes sind erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1991 beginnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Art. 10 und 11: nicht abgefragt (Übergangsbestimmungen aus BGBl. Nr. 475/1990. Das RIS führt Rechtsprechung dazu nicht unter ‚GmbHG Art. 10‘ oder ‚GmbHG Art. 11‘ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht ‚keine Rechtsprechung‘), sondern allenfalls unter dem Änderungsgesetz; eine Suche nach dem Änderungsgesetz ist nicht gemacht). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Tag des Inkrafttretens (Abs 1, 5, 10, 14):** Art. 10 und 11 nennen ihn nicht (Art. 11 Abs 3 führt das RIS nur als Anmerkung). Das Modell nimmt ihn als Eingabe; erste Anwendung auf Geschäftsjahre ist davon getrennt (Art. 11 Abs 1).
* **‚gleichmäßig verteilt‘ (Abs 1 und 3):** Wer mehr als den gleichmäßigen Teil, aber nicht das volle Ausmaß nachholt, ist weder gleichmäßig verteilt noch ‚vorzeitig angepasst‘ (Abs 1) oder ‚voll eingestellt‘ (Abs 4). Ob das zulässig ist, sagt der Text nicht: `offen` (`gleichmaessig10_90`). Ein Bruchteil ist in ganzen Schilling nicht immer genau erreichbar; jeder Betrag zwischen abgerundetem und aufgerundetem Teil gilt als gleichmäßig (Annahme).
* **Erstes Geschäftsjahr nach dem 31. Dezember 1993 und Abs 9 (Abs 8):** ‚Für das … beginnende Geschäftsjahr‘ nennt ein Geschäftsjahr; die Kennzahlen des § 246 gelten nach Abs 9 erst ab dem nach dem 31. Dezember 1995 beginnenden. Für die Geschäftsjahre dazwischen sagt Art. 10 wörtlich nichts; die Gegenlesart lässt die Größenordnungen des Abs 8 bis dahin wirken. `Lesart8_10_90`, beide rechnen (`groessen8_10_90`); `lesarten8_10_90` zeigt die Abweichung.
* **‚gemäß Z 1500 Millionen‘ und ‚gemäß Z 2420 Millionen‘ (Abs 8):** Das RIS hat die Ziffer und den Betrag zusammengezogen. Das Modell liest ‚gemäß Z 1: 500 Millionen‘ und ‚gemäß Z 2: 420 Millionen‘ (die Ziffern des § 246 Abs 1 HGB); 1,5 Milliarden oder 2,42 Milliarden Schilling neben 1 Milliarde und 840 Millionen Umsatz ergäben kein Verhältnis wie in § 246.
* **‚Merkmale enthalten‘ (Abs 8 und 9):** Ob ‚enthalten‘ ‚nicht überschreiten‘ oder ‚ausweisen‘ meint, sagt der Text nicht. Die Bedingung ist eine Wertung ohne Voreinstellung; die Größenordnungen selbst rechnet `zutreffen8_10_90` wie § 246 (höchstens eines überschritten).
* **‚dies es Bundesgesetzes‘ (Abs 1 Satz 2):** Schreibfehler des RIS für ‚dieses‘.
* **§ 211 Abs. 2 HGB (Abs 1 bis 4):** Den Ansatz von Abfertigungen und Pensionen regelt heute § 211 Abs 1 UGB; Abs 2 regelt die Abzinsung. Das Modell nimmt das ‚vorgeschriebene Ausmaß‘ und die ‚gebotene Rückstellung‘ als Eingabe.
* **‚Übergangsstichtag‘ (Abs 13):** Der Text bestimmt ihn nicht. Das Modell nimmt ihn als Eingabe; naheliegend ist der Beginn des ersten Geschäftsjahrs der Anwendung (nicht gerechnet).
* **‚gleichen Voraussetzungen‘ bei Aktiengesellschaften (Abs 10 Satz 2):** Satz 1 nennt Gesellschaften mit beschränkter Haftung. Das Modell nimmt für Satz 2 die frühere Prüfungspflicht und die überschrittenen Merkmale; was ‚bereits bei erstmaliger Anwendung … gültig‘ für den Zeitpunkt heißt, rechnet es nicht.
* **Letzte sieben Geschäftsjahre (Abs 6):** gezählt vor dem ersten Geschäftsjahr der Anwendung (das unmittelbar vorhergehende ist das erste); Zugänge im ersten Jahr der Anwendung erfasst Satz 1 nicht, sie fallen unter § 205 HGB selbst (Annahme).

## Befunde

* **Erste Anwendung (`geschaeftsjahr11_90_beispiele`):** Pflichtig ist das Geschäftsjahr ab 1. Jänner 1992, nicht das ab 1. Jänner 1991 oder das ab 31. Dezember 1991. Auf ein früheres darf die Gesellschaft das neue Recht anwenden, aber nur insgesamt (`frueher11_10_90`).
* **Abfertigungen (`abfertigung10_90_beispiele`):** Fehlbetrag 300 000 S, Inkrafttreten 1. Jänner 1991: Am 31. Dezember 1991 (Jahr 0) ist noch nichts nachzuholen; am 1. Jänner 1992 (Jahr 1) 60 000 S; nach fünf Jahren der volle Betrag. Wer am 1. Jänner 1992 100 000 S nachgeholt hat: `offen`; 300 000 S: angepasst; 50 000 S: zu wenig.
* **Pensionen (`pension10_90_beispiele`):** Verteilung über 20 Jahre zulässig, über 21 nicht. Fehlbetrag 100 S über 3 Jahre: nach einem Jahr genügen 33 oder 34 S. Wer voll einstellt, darf den Unterschied zum Teil nach Abs 3 als aktiven Rechnungsabgrenzungsposten zeigen (nach einem Jahr 66 oder 67 S) und muss ihn im Anhang erläutern.
* **Rücklagen (`ruecklagen10_90_beispiele`):** Auflösung von 150 aus Beständen 100, 80, 50 (am frühesten gebildet zuerst): 100 aus dem ersten, 50 aus dem zweiten. Mehr als der Bestand: unmöglich.
* **Abs 8 und 9 (`groessen8_10_90_beispiele`, `lesarten8_10_90`):** Für das Geschäftsjahr ab 1. Jänner 1994 gelten die Größenordnungen in Schilling; für das ab 1. Jänner 1995 nur in der Gegenlesart; ab 1. Jänner 1996 die Kennzahlen des § 246. Davor schließt Abs 9 sie aus.
* **Abgleich mit `UGB.PassivpostenWertansaetze` (`abfertigung10_90_und_211`):** Die gebotene Rückstellung kann aus `PassivpostenWertansaetze.ansatz .abfertigung` kommen (400 im Beispiel des Moduls); bei ausgewiesenen 100 ist der Fehlbetrag 300, im ersten Jahr 60. Die Module widersprechen sich nicht; welche Fassung des § 211 Abs 2 HGB 1990 das Ausmaß vorschrieb, ist nicht geprüft.
* **Abgleich mit `UGB.KonzernabschlussPflicht` (`groessen8_10_90_und_246`):** Abs 8 nennt 1000 Arbeitnehmer, § 246 Abs 1 UGB in den Fassungen bis 2023 und ab 2024 250. Eine Gruppe mit 600 Arbeitnehmern und zu großer Bilanzsumme erfüllt die Größenordnung des Abs 8 Z 1, nach geltendem § 246 nicht. Beträge sind in Schilling und Euro und nicht umgerechnet.
* **Abgleich mit `UGB.AbschlusspruefungPflichtBestellung` (`pruefung10_90_und_268`):** Eine früher prüfungspflichtige GmbH, die in beiden Vorjahren zwei Merkmale des § 221 überschritt, ist ab dem Geschäftsjahr 1992 zu prüfen; nach geltendem § 268 ist eine mittelgroße GmbH zu prüfen, eine kleine ohne Aufsichtsrat nicht. Für die kleine sagt Abs 10 nichts. Die Module stimmen überein.
* **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (`satzung10_90_und_4`):** Abs 14 lässt ab dem Inkrafttreten die zwingenden gesetzlichen Bestimmungen gelten, § 4 Abs 2 nimmt widersprechenden Bestimmungen die Wirkung. Beide führen zum Gesetz; § 4 Abs 2 erfasst jeden Widerspruch zum GmbHG, Abs 14 nur zwingende Bestimmungen des Rechnungslegungsgesetzes.

**Annahmen:**

* Kodierung: Pflicht, Erlaubnis oder Geltung = `besteht`; ausdrücklich ausgeschlossen (‚erstmals‘, ‚erstmalig‘, ‚jedoch nur insgesamt‘, ‚längstens‘, ‚brauchen … erst‘, ‚brauchen … nicht‘) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘. ‚nach dem 31. Dezember …‘ beginnt mit dem folgenden Tag.
* Tage als `KalenderTag`, verglichen über `Datum.lt`. Den Fristkalender (`Grundlagen.Fristende`) benutzt das Modul nicht: Die Feiertagsregeln der Jahre 1990 bis 1996 sind nicht belegt. Die Stufen des Abs 1 sind keine Handlungsfristen, sondern Bilanzziele an einem Stichtag: Stufe `k` gilt ab dem `k`-ten Jahrestag des Inkrafttretens (`Datum.plusJahre`), ohne Verschiebung.
* Beträge in ganzen Schilling, ohne Umrechnung in Euro. Überschrittene Merkmale (Abs 10) als Zahl von 0 bis 3; mehr ist unmöglich.
* Den Inhalt des neuen Bilanzrechts (HGB in der Fassung des Rechnungslegungsgesetzes, AktG 1965) rechnet das Modell nicht.

## Mutationstest

Lauf am 20. Dezember 2026 (`tools/mutiere.py`, `-j 1`, Verzeichnis `~/scratch/mut/gmbhg-p6/Uebergang1990`): 236 Mutanten, 208 gültig, 197 getötet, 11 überlebt, 28 ungültig (Fehler in einer Definition). Behandlung der Überlebenden: `jahre10_90` (Vergleich vor dem Inkrafttreten, gleichwertig; der Zweig war überflüssig und ist entfernt; `k - 2` statt `k - 1`: Beispiel mit Inkrafttreten am 1. Juli 1991 ergänzt), `pension10_90` (voll nachgeholter Fehlbetrag bei mehr als 20 Jahren: Code berichtigt auf `ja`, Beispiel ergänzt), `p278_10_90` (vier Grenzmutanten: Beispiele mit 3 überschrittenen Merkmalen ergänzt), `wertansatz10_90` (zwei: Abgang am Tag der Entstehung und Entstehung am Übergangsstichtag ergänzt). Nachlauf `--def` für `jahre10_90`, `pension10_90`, `p278_10_90`, `wertansatz10_90`, `aufloesung10_90`, `fuenfJahre10_90` (Verzeichnis `…/Uebergang1990b`): 60 Mutanten, 50 gültig, 48 getötet, 2 überlebt, 10 ungültig. Die zwei Überlebenden sind gleichwertig: `fuenfJahre10_90` vertauscht die Argumente von `Wertung.und` (vertauschbar), `aufloesung10_90` mit `n < b` statt `n ≤ b` (bei `n = b` liefert der Rest mit 0 dieselbe Liste). Definitionen ohne gültigen Werkzeug-Mutanten (`schaetzung10_90`, `kapitalruecklage10_90`): drei Handmutanten (feste Wertung statt Eingabe, `Wertung.nicht` weggelassen), alle getötet (`ermittlung10_90_beispiele`, `ruecklagen10_90_beispiele`); Handmutanten unter `~/scratch/gmbhg/tmp-Uebergang1990/`, ohne Protokoll im Repository. Sätze ohne brechenden Mutanten im vollen Lauf: keine.

## Nicht modelliert

* @nicht-modelliert art11/abs2: Anmerkung des RIS (betrifft das Handelsgesetzbuch, RGBl. S 219/1897) ohne Normtext.
* @nicht-modelliert art11/abs3: Anmerkung des RIS (Außerkrafttretensbestimmung) ohne Normtext.
* @nicht-modelliert art11/abs4: Anmerkung des RIS (Vollziehungsklausel) ohne Normtext.

Nicht abgebildet sind das Bilanzrecht des HGB in der Fassung des Rechnungslegungsgesetzes und des AktG 1965, die Schätzung selbst (Abs 2 Satz 2) und die Darstellung des Anlagenspiegels (Abs 12).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 10 und 11 GmbHG (BGBl. Nr. 475/1990) | `geschaeftsjahr11_90_beispiele`, `abfertigung10_90_beispiele`, `lesarten8_10_90`, `pruefung10_90_und_268`, `groessen8_10_90_und_246`

namespace AustrianLawLean.GmbHG.Uebergang1990

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Erste Anwendung (Art. 11 Abs 1, Art. 10 Abs 11) -/

/-- **Art. 11 Abs 1:** Der Stichtag, 31. Dezember 1991; erfasst sind Geschäftsjahre, die danach beginnen.
    * @key art11/abs1 -/
def stichtag11_90 : Datum := ⟨1991, 12, 31⟩

/-- **Art. 11 Abs 1:** Ist das neue Recht auf das Geschäftsjahr, das am Tag `beginn` beginnt, anzuwenden? Nach dem 31. Dezember 1991: `besteht`. Für frühere Geschäftsjahre sagt Abs 1 nichts (‚nicht geregelt‘: keine Pflicht, aber auch kein Verbot; die freiwillige Anwendung regelt Art. 10 Abs 11, `frueher11_10_90`).
    * @key art11/abs1 -/
def geschaeftsjahr11_90 (beginn : KalenderTag) : Ausgang :=
  if Datum.lt stichtag11_90 beginn.val then .besteht else .nichtGeregelt

/-- **Art. 10 Abs 11:** Darf das neue Recht auf das Geschäftsjahr, das am Tag `beginn` beginnt, schon angewendet werden? Für ein früheres Geschäftsjahr (Beginn bis 31. Dezember 1991): `besteht`, wenn es `insgesamt` angewendet wird; ‚jedoch nur insgesamt‘: bei teilweiser Anwendung `ausgeschlossen`; `offen` bleibt `offen`. Für spätere Geschäftsjahre gilt Art. 11 Abs 1, Abs 11 sagt nichts.
    * @key art10@NOR12160175/abs11 -/
def frueher11_10_90 (beginn : KalenderTag) (insgesamt : Wertung) : Ausgang :=
  if Datum.lt stichtag11_90 beginn.val then .nichtGeregelt
  else match insgesamt with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-! ## Gleichmäßige Verteilung (Abs 1, 3 und 4) -/

/-- **Art. 10 Abs 1 und 3 (Baustein):** Der gleichmäßige Teil des Fehlbetrags `fehlbetrag` nach `k` von `n` Jahren, als abgerundeter und aufgerundeter Betrag in ganzen Schilling. Nach `n` Jahren der volle Betrag. Null Jahre der Verteilung sind unmöglich (`none`).
    * @key art10@NOR12160175/abs1/satz1
    * @key art10@NOR12160175/abs3/satz1 -/
def teil10_90 (fehlbetrag n k : Nat) : Option (Nat × Nat) :=
  if n = 0 then none
  else
    let z := fehlbetrag * min k n
    some (z / n, (z + n - 1) / n)

/-- **Art. 10 Abs 1 und 3:** Ist der Fehlbetrag nach `k` von `n` Jahren mit `nachgeholt` ‚gleichmäßig verteilt‘ nachgeholt? Voll nachgeholt: `ja` (vorzeitige Anpassung, Abs 1 Satz 1 zweiter Halbsatz, Abs 4 Satz 1); der gleichmäßige Teil (abgerundet bis aufgerundet): `ja`; weniger: `nein`; mehr, aber nicht voll: `offen` (Wortlautfrage). Mehr als der Fehlbetrag oder null Jahre: unmöglich (`none`).
    * @key art10@NOR12160175/abs1/satz1
    * @key art10@NOR12160175/abs3/satz1
    * @key art10@NOR12160175/abs4/satz1 -/
def gleichmaessig10_90 (fehlbetrag n k nachgeholt : Nat) : Option Wertung :=
  if fehlbetrag < nachgeholt then none
  else match teil10_90 fehlbetrag n k with
    | none => none
    | some (unten, oben) =>
      if nachgeholt = fehlbetrag then some .ja
      else if nachgeholt < unten then some .nein
      else if nachgeholt ≤ oben then some .ja
      else some .offen

/-- **Art. 10 Abs 1 Satz 1:** Wie viele volle Jahre sind vom Inkrafttreten (Tag `inkrafttreten`) bis zum Bilanzstichtag `stichtag` vergangen? Jahr `k` ist erreicht ab dem `k`-ten Jahrestag. Ein Stichtag vor dem Inkrafttreten zählt 0 (die Differenz der Jahre ist dann 0 oder der Jahrestag nicht erreicht).
    * @key art10@NOR12160175/abs1/satz1 -/
def jahre10_90 (inkrafttreten stichtag : KalenderTag) : Nat :=
  let k := stichtag.val.jahr - inkrafttreten.val.jahr
  if Datum.lt stichtag.val (inkrafttreten.val.plusJahre k) then k - 1 else k

/-- **Art. 10 Abs 1 Satz 1:** Ist das vorgeschriebene Ausmaß der Abfertigungsrückstellung am Bilanzstichtag `stichtag` erreicht, wenn vom Fehlbetrag `fehlbetrag` bei Inkrafttreten bis dahin `nachgeholt` nachgeholt ist? Verteilung über fünf Jahre nach dem Inkrafttreten (`gleichmaessig10_90`).
    * @key art10@NOR12160175/abs1/satz1 -/
def abfertigung10_90 (inkrafttreten stichtag : KalenderTag) (fehlbetrag nachgeholt : Nat) : Option Wertung :=
  gleichmaessig10_90 fehlbetrag 5 (jahre10_90 inkrafttreten stichtag) nachgeholt

/-- Eine Rückstellung, auf die Abs 1 anzuwenden sein kann. -/
inductive Rueckstellung10_90 where
  /-- Für Abfertigungsverpflichtungen. -/
  | abfertigung
  /-- Für eine andere Verpflichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- **Art. 10 Abs 1 Satz 2:** Gilt die Verteilung über fünf Jahre? Für Abfertigungen `besteht` sie (Satz 1); für eine andere Verpflichtung, wenn sie `aehnlich` ist und bei Inkrafttreten `nachzuholen` war (beides Wertungen, `folgeWenn`).
    * @key art10@NOR12160175/abs1/satz1
    * @key art10@NOR12160175/abs1/satz2 -/
def fuenfJahre10_90 (r : Rueckstellung10_90) (aehnlich nachzuholen : Wertung) : Ausgang :=
  match r with
  | .abfertigung => .besteht
  | .andere => folgeWenn (Wertung.und aehnlich nachzuholen)

/-! ## Pensionsrückstellungen (Abs 2 bis 4) -/

/-- **Art. 10 Abs 2 Satz 1:** Ist die gebotene Pensionsrückstellung für das Geschäftsjahr, das am Tag `beginn` beginnt, zu ermitteln, wenn das erste Geschäftsjahr der Anwendung am Tag `ersteAnwendung` beginnt? Ab diesem: `besteht`; davor sagt Satz 1 nichts.
    * @key art10@NOR12160175/abs2/satz1 -/
def ermittlung10_90 (ersteAnwendung beginn : KalenderTag) : Ausgang :=
  if Datum.lt beginn.val ersteAnwendung.val then .nichtGeregelt else .besteht

/-- **Art. 10 Abs 2 Satz 2:** Ist der Betrag unter Beachtung der Vorsicht zu schätzen? Wenn er nur mit `unverhaeltnismaessigemAufwand` zu ermitteln ist (Wertung): `besteht`; sonst sagt Satz 2 nichts.
    * @key art10@NOR12160175/abs2/satz2 -/
def schaetzung10_90 (unverhaeltnismaessigemAufwand : Wertung) : Ausgang :=
  folgeWenn unverhaeltnismaessigemAufwand

/-- **Art. 10 Abs 3 Satz 1:** Der Fehlbetrag zu Beginn des Geschäftsjahrs der erstmaligen Anwendung: gebotene Rückstellung weniger der im vorausgehenden Jahresabschluss ausgewiesenen; ist genug ausgewiesen, 0.
    * @key art10@NOR12160175/abs3/satz1 -/
def fehlbetrag10_90 (geboten ausgewiesen : Nat) : Nat :=
  geboten - ausgewiesen

/-- **Art. 10 Abs 3 Satz 1:** Darf der Fehlbetrag über `jahre` Jahre verteilt werden? ‚längstens zwanzig Jahre‘: bis 20 `besteht`, darüber `ausgeschlossen`. Null Jahre: unmöglich (`none`).
    * @key art10@NOR12160175/abs3/satz1 -/
def verteilung10_90 (jahre : Nat) : Option Ausgang :=
  if jahre = 0 then none
  else if jahre ≤ 20 then some .besteht
  else some .ausgeschlossen

/-- **Art. 10 Abs 3 Satz 1:** Ist der Fehlbetrag nach `k` von `jahre` Jahren mit `nachgeholt` gleichmäßig nachgeholt? Wie `gleichmaessig10_90`; eine Verteilung über mehr als 20 Jahre ist nicht zulässig (`verteilung10_90`), das Maß ist dann `nein`, außer der Fehlbetrag ist voll nachgeholt (`ja`).
    * @key art10@NOR12160175/abs3/satz1 -/
def pension10_90 (fehlbetrag jahre k nachgeholt : Nat) : Option Wertung :=
  if 20 < jahre then
    (if fehlbetrag < nachgeholt then none else if nachgeholt = fehlbetrag then some .ja else some .nein)
  else gleichmaessig10_90 fehlbetrag jahre k nachgeholt

/-- **Art. 10 Abs 3 Satz 2:** Ist der noch offene Fehlbetrag `offenerFehlbetrag` unter der Bilanz anzugeben und im Anhang zu erläutern? Ist einer offen: `besteht`; ist keiner offen, sagt Satz 2 nichts.
    * @key art10@NOR12160175/abs3/satz2 -/
def angabe10_90 (offenerFehlbetrag : Nat) : Ausgang :=
  if 0 < offenerFehlbetrag then .besteht else .nichtGeregelt

/-- **Art. 10 Abs 4 Satz 1:** Darf die Rückstellung nach `k` von `jahre` Jahren voll eingestellt werden? ‚vor Ablauf der Übergangsfrist‘: `besteht`; nach Ablauf sagt Satz 1 nichts (dann ist ohnehin der volle Betrag nachzuholen).
    * @key art10@NOR12160175/abs4/satz1 -/
def vollEinstellen10_90 (jahre k : Nat) : Ausgang :=
  if k < jahre then .besteht else .nichtGeregelt

/-- **Art. 10 Abs 4 Satz 2:** Der Unterschiedsbetrag zwischen voll eingestellter Rückstellung und dem Teil nach Abs 3 nach `k` von `jahre` Jahren: Fehlbetrag weniger aufgerundetem und abgerundetem Teil. Null Jahre: `none`.
    * @key art10@NOR12160175/abs4/satz2 -/
def unterschied10_90 (fehlbetrag jahre k : Nat) : Option (Nat × Nat) :=
  match teil10_90 fehlbetrag jahre k with
  | none => none
  | some (unten, oben) => some (fehlbetrag - oben, fehlbetrag - unten)

/-- **Art. 10 Abs 4 Satz 2:** Darf der Unterschiedsbetrag unter den aktiven Rechnungsabgrenzungsposten gesondert ausgewiesen werden? ‚In diesem Fall‘ (`vollEingestellt`): `besteht`; sonst sagt Satz 2 nichts.
    * @key art10@NOR12160175/abs4/satz2 -/
def rap10_90 (vollEingestellt : Bool) : Ausgang :=
  if vollEingestellt then .besteht else .nichtGeregelt

/-- **Art. 10 Abs 4 Satz 3:** Ist der Betrag im Anhang zu erläutern? Wenn er ausgewiesen ist: `besteht`; sonst sagt Satz 3 nichts.
    * @key art10@NOR12160175/abs4/satz3 -/
def rapAnhang10_90 (ausgewiesen : Bool) : Ausgang :=
  if ausgewiesen then .besteht else .nichtGeregelt

/-! ## Rücklagen (Abs 5 und 6) -/

/-- **Art. 10 Abs 5 Satz 1:** Ist die Rücklage im Rahmen der Kapitalrücklagen auszuweisen? Wenn sie bei Inkrafttreten nicht zweifelsfrei zuzuordnen war (`zweifelsfrei` ist `nein`): `besteht`; bei zweifelsfreier Zuordnung sagt Satz 1 nichts (es gilt die Zuordnung).
    * @key art10@NOR12160175/abs5/satz1 -/
def kapitalruecklage10_90 (zweifelsfrei : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht zweifelsfrei)

/-- **Art. 10 Abs 5 Satz 2:** Aus welchen Beständen stammt ein Auflösungsbetrag `betrag`? Die Bestände sind in der Reihenfolge ihrer Bildung gegeben (am frühesten gebildet zuerst); das Ergebnis nennt den Betrag je Bestand. Mehr als alle Bestände zusammen: unmöglich (`none`).
    * @key art10@NOR12160175/abs5/satz2 -/
def aufloesung10_90 : List Nat → Nat → Option (List Nat)
  | [], 0 => some []
  | [], _ + 1 => none
  | b :: bs, n =>
    if n ≤ b then some (n :: bs.map (fun _ => 0))
    else (aufloesung10_90 bs (n - b)).map (b :: ·)

/-- Wie genau der Stand nach Abs 6 Satz 1 zu bestimmen ist. -/
inductive Genauigkeit10_90 where
  /-- Genau (Zugänge der letzten sieben Geschäftsjahre). -/
  | genau
  /-- Näherungsweise (Zugänge der Jahre davor). -/
  | naeherungsweise
  /-- Satz 1 erfasst den Zugang nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **Art. 10 Abs 6 Satz 1:** Wie ist der Stand der unversteuerten Rücklagen für einen Anlagenzugang zu bestimmen, der `vorher` Geschäftsjahre vor dem ersten Jahr der Anwendung lag (1 = das unmittelbar vorhergehende, 0 = im ersten Jahr der Anwendung)? Für Kapitalgesellschaften: 1 bis 7 genau, davor näherungsweise; 0 erfasst Satz 1 nicht (Annahme). Für andere Kaufleute erfasst Satz 1 nichts.
    * @key art10@NOR12160175/abs6/satz1 -/
def stand6_10_90 (kapitalgesellschaft : Bool) (vorher : Nat) : Genauigkeit10_90 :=
  if !kapitalgesellschaft || vorher = 0 then .nichtErfasst
  else if vorher ≤ 7 then .genau
  else .naeherungsweise

/-- **Art. 10 Abs 6 Satz 2:** Müssen die übrigen Kaufleute (nicht Kapitalgesellschaften) die unversteuerten Rücklagen für einen Zugang `vorher` Geschäftsjahre vor dem ersten Jahr der Anwendung ausweisen? ‚brauchen … erst für die ab der erstmaligen Anwendung getätigten‘: für frühere Zugänge (`vorher` ab 1) `ausgeschlossen`; für spätere sagt Satz 2 nichts (die Pflicht folgt aus § 205 HGB). Für Kapitalgesellschaften sagt Satz 2 nichts.
    * @key art10@NOR12160175/abs6/satz2 -/
def ausweis6_10_90 (kapitalgesellschaft : Bool) (vorher : Nat) : Ausgang :=
  if kapitalgesellschaft then .nichtGeregelt
  else if 0 < vorher then .ausgeschlossen
  else .nichtGeregelt

/-! ## Vorjahreszahlen (Abs 7) -/

/-- **Art. 10 Abs 7:** Sind im Jahresabschluss des Geschäftsjahrs, das am Tag `beginn` beginnt, die Vorjahreszahlen anzugeben, wenn das erste Geschäftsjahr der Anwendung am Tag `ersteAnwendung` beginnt? Bei erstmaliger Anwendung ‚brauchen nicht‘: `ausgeschlossen` (keine Pflicht); für andere Geschäftsjahre sagt Abs 7 nichts.
    * @key art10@NOR12160175/abs7 -/
def vorjahreszahlen10_90 (ersteAnwendung beginn : KalenderTag) : Ausgang :=
  if beginn.val = ersteAnwendung.val then .ausgeschlossen else .nichtGeregelt

/-! ## Größenordnungen und Kennzahlen (Abs 8 und 9) -/

/-- Die Größenordnungen des Abs 8 in ganzen Schilling (Bilanzsumme, Umsatzerlöse) und Köpfen (Arbeitnehmer). -/
structure Groessen10_90 where
  bilanzsumme : Nat
  umsatz : Nat
  arbeitnehmer : Nat
  deriving DecidableEq, Repr

/-- **Art. 10 Abs 8 Z 1:** 500 Millionen Schilling Bilanzsumme, 1 Milliarde Schilling Umsatzerlöse, 1000 Arbeitnehmer.
    * @key art10@NOR12160175/abs8/z1 -/
def z1_8_10_90 : Groessen10_90 := ⟨500000000, 1000000000, 1000⟩

/-- **Art. 10 Abs 8 Z 2:** 420 Millionen Schilling Bilanzsumme, 840 Millionen Schilling Umsatzerlöse, 1000 Arbeitnehmer.
    * @key art10@NOR12160175/abs8/z2 -/
def z2_8_10_90 : Groessen10_90 := ⟨420000000, 840000000, 1000⟩

/-- **Art. 10 Abs 8 Z 1 und 2:** Treffen die Größenordnungen `g` auf die Werte zu? Wie bei § 246 Abs 1: mindestens zwei der drei Werte überschreiten die Größenordnung nicht.
    * @key art10@NOR12160175/abs8/z1
    * @key art10@NOR12160175/abs8/z2 -/
def zutreffen8_10_90 (g : Groessen10_90) (bilanzsumme umsatz arbeitnehmer : Nat) : Bool :=
  decide (2 ≤ (if bilanzsumme ≤ g.bilanzsumme then 1 else 0) + (if umsatz ≤ g.umsatz then 1 else 0) +
    (if arbeitnehmer ≤ g.arbeitnehmer then 1 else 0))

/-- Zwei Lesarten des Abs 8 für die Geschäftsjahre zwischen dem ersten nach dem 31. Dezember 1993 und dem ersten nach dem 31. Dezember 1995. -/
inductive Lesart8_10_90 where
  /-- Wörtlich: nur ‚das‘ erste Geschäftsjahr; für spätere sagt Abs 8 nichts. -/
  | wortlaut
  /-- Gegenlesart: die Größenordnungen wirken bis zum Beginn des Abs 9. -/
  | bisAbs9
  deriving DecidableEq, Repr

/-- **Art. 10 Abs 8 Satz 1:** Sind die Größenordnungen des Abs 8 für das Geschäftsjahr, das am Tag `beginn` beginnt (das vorhergehende begann am Tag `vorher`), wirksam? Für das erste Geschäftsjahr, das nach dem 31. Dezember 1993 beginnt: wenn die Jahresabschlüsse der beiden Vorjahre die Merkmale `enthalten` (Wertung, `folgeWenn`). Für die späteren bis zum 31. Dezember 1995 nach der Lesart; davor und danach sagt Abs 8 nichts. Ein vorhergehendes Geschäftsjahr, das nicht vor `beginn` beginnt, ist unmöglich (`none`).
    * @key art10@NOR12160175/abs8/satz1 -/
def groessen8_10_90 (l : Lesart8_10_90) (vorher beginn : KalenderTag) (enthalten : Wertung) : Option Ausgang :=
  if !Datum.lt vorher.val beginn.val then none
  else if !Datum.lt ⟨1993, 12, 31⟩ beginn.val then some .nichtGeregelt
  else if !Datum.lt ⟨1993, 12, 31⟩ vorher.val then some (folgeWenn enthalten)
  else if Datum.lt ⟨1995, 12, 31⟩ beginn.val then some .nichtGeregelt
  else match l with
    | .wortlaut => some .nichtGeregelt
    | .bisAbs9 => some (folgeWenn enthalten)

/-- **Art. 10 Abs 9:** Sind die Kennzahlen des § 246 Abs 1 HGB auf das Geschäftsjahr, das am Tag `beginn` beginnt, anzuwenden? Nach dem 31. Dezember 1995: wenn die Jahresabschlüsse der beiden Vorjahre die Merkmale `enthalten` (`folgeWenn`); davor ‚erstmalig‘ nicht: `ausgeschlossen`.
    * @key art10@NOR12160175/abs9 -/
def kennzahlen9_10_90 (beginn : KalenderTag) (enthalten : Wertung) : Ausgang :=
  if Datum.lt ⟨1995, 12, 31⟩ beginn.val then folgeWenn enthalten else .ausgeschlossen

/-! ## Prüfung (Abs 10) -/

/-- **Art. 10 Abs 10 Satz 1:** Sind die Vorschriften über Prüfung und Offenlegung auf das Geschäftsjahr, das am Tag `beginn` beginnt, anzuwenden? Für eine GmbH, die vor dem Inkrafttreten `vorherPruefungspflichtig` war und in beiden Vorjahren (`ueberschritten1`, `ueberschritten2`) mindestens zwei der drei Merkmale des § 221 HGB überschritt: nach dem 31. Dezember 1991 `besteht`; für frühere Geschäftsjahre sagt ‚erstmals‘ nichts (‚nicht geregelt‘, wie `geschaeftsjahr11_90`). Sonst sagt Abs 10 nichts. Mehr als drei überschrittene Merkmale sind unmöglich (`none`).
    * @key art10@NOR12160175/abs10/satz1 -/
def pruefung10_90 (vorherPruefungspflichtig : Bool) (ueberschritten1 ueberschritten2 : Nat) (beginn : KalenderTag) : Option Ausgang :=
  if 3 < ueberschritten1 ∨ 3 < ueberschritten2 then none
  else if vorherPruefungspflichtig ∧ 2 ≤ ueberschritten1 ∧ 2 ≤ ueberschritten2 then
    some (if Datum.lt stichtag11_90 beginn.val then .besteht else .nichtGeregelt)
  else some .nichtGeregelt

/-- **Art. 10 Abs 10 Satz 2:** Gilt § 278 HGB für eine kleine Aktiengesellschaft schon bei erstmaliger Anwendung? Unter den Voraussetzungen des Satzes 1 (frühere Prüfungspflicht, zwei Merkmale in beiden Vorjahren überschritten): `besteht`; sonst sagt Satz 2 nichts. Mehr als drei überschrittene Merkmale: `none`.
    * @key art10@NOR12160175/abs10/satz2 -/
def p278_10_90 (kleineAG vorherPruefungspflichtig : Bool) (ueberschritten1 ueberschritten2 : Nat) : Option Ausgang :=
  if 3 < ueberschritten1 ∨ 3 < ueberschritten2 then none
  else if kleineAG ∧ vorherPruefungspflichtig ∧ 2 ≤ ueberschritten1 ∧ 2 ≤ ueberschritten2 then some .besteht
  else some .nichtGeregelt

/-! ## Anlagenspiegel, Wertansatz, Gesellschaftsvertrag (Abs 12 bis 14) -/

/-- Was im Anlagenspiegel darzustellen ist. -/
inductive Posten10_90 where
  /-- Ein Vermögensgegenstand des Anlagevermögens (Satz 1). -/
  | anlagevermoegen
  /-- Der Posten ‚Aufwendungen für das Ingangsetzen, Erweitern und Umstellen eines Betriebes‘ (Satz 2). -/
  | ingangsetzung
  /-- Etwas anderes. -/
  | anderer
  deriving DecidableEq, Repr

/-- **Art. 10 Abs 12 Satz 1 und 2:** Dürfen bei erstmaliger Anwendung des § 226 Abs 1 HGB die Buchwerte des Vorjahrs als ursprüngliche Anschaffungs- oder Herstellungskosten übernommen werden? Für das Anlagevermögen und den Posten des Satzes 2, wenn die Kosten `nichtFeststellbar` sind (ohne unverhältnismäßige Kosten oder Verzögerungen; Wertung, `folgeWenn`). Nicht bei erstmaliger Anwendung oder für einen anderen Posten sagt Abs 12 nichts.
    * @key art10@NOR12160175/abs12/satz1
    * @key art10@NOR12160175/abs12/satz2 -/
def buchwert10_90 (p : Posten10_90) (erstmalig : Bool) (nichtFeststellbar : Wertung) : Ausgang :=
  if !erstmalig then .nichtGeregelt
  else match p with
    | .anderer => .nichtGeregelt
    | _ => folgeWenn nichtFeststellbar

/-- **Art. 10 Abs 12 Satz 3:** Muss die Anwendung der Sätze 1 und 2 im Anhang angegeben werden? Für eine Kapitalgesellschaft, die sie `angewendet` hat: `besteht`; sonst sagt Satz 3 nichts.
    * @key art10@NOR12160175/abs12/satz3 -/
def anhang12_10_90 (kapitalgesellschaft angewendet : Bool) : Ausgang :=
  if kapitalgesellschaft && angewendet then .besteht else .nichtGeregelt

/-- **Art. 10 Abs 13:** Darf der bisherige Wertansatz für einen Vermögensgegenstand oder eine Schuld beibehalten werden, die am Tag `entstehung` entstand und am Tag `abgang` abging (`none`: noch vorhanden)? Wenn sie am Übergangsstichtag (`uebergangsstichtag`, Eingabe) bestand: `besteht`; sonst sagt Abs 13 nichts. Ein Abgang vor der Entstehung ist unmöglich (`none`).
    * @key art10@NOR12160175/abs13 -/
def wertansatz10_90 (uebergangsstichtag entstehung : KalenderTag) (abgang : Option KalenderTag) : Option Ausgang :=
  match abgang with
  | some a =>
    if Datum.lt a.val entstehung.val then none
    else if !Datum.lt uebergangsstichtag.val entstehung.val && Datum.lt uebergangsstichtag.val a.val then some .besteht
    else some .nichtGeregelt
  | none => some (if Datum.lt uebergangsstichtag.val entstehung.val then .nichtGeregelt else .besteht)

/-- **Art. 10 Abs 14:** Gelten am Tag `tag` die gesetzlichen Bestimmungen statt einer Bestimmung der Satzung oder des Gesellschaftsvertrags, die einer zwingenden Bestimmung `widerspricht` (Wertung)? Ab dem Inkrafttreten (Tag `inkrafttreten`, Eingabe): `folgeWenn`; davor sagt Abs 14 nichts.
    * @key art10@NOR12160175/abs14 -/
def satzung10_90 (inkrafttreten tag : KalenderTag) (widerspricht : Wertung) : Ausgang :=
  if Datum.lt tag.val inkrafttreten.val then .nichtGeregelt else folgeWenn widerspricht

/-! ## Sätze -/

/-- **Art. 11 Abs 1 und Art. 10 Abs 11, beidseitig:** Geschäftsjahr ab 1. Jänner 1992: anzuwenden; ab 31. Dezember 1991 oder 1. Jänner 1991: nicht pflichtig. Frühere Anwendung insgesamt: zulässig; teilweise: ausgeschlossen; `offen` bleibt `offen`; für das Geschäftsjahr ab 1. Jänner 1992 sagt Abs 11 nichts. -/
theorem geschaeftsjahr11_90_beispiele :
    geschaeftsjahr11_90 (kt 1992 1 1) = .besteht ∧ geschaeftsjahr11_90 (kt 1991 12 31) = .nichtGeregelt ∧
    geschaeftsjahr11_90 (kt 1991 1 1) = .nichtGeregelt ∧
    frueher11_10_90 (kt 1991 1 1) .ja = .besteht ∧ frueher11_10_90 (kt 1991 12 31) .nein = .ausgeschlossen ∧
    frueher11_10_90 (kt 1991 1 1) .offen = .offen ∧ frueher11_10_90 (kt 1992 1 1) .ja = .nichtGeregelt ∧
    frueher11_10_90 (kt 1992 1 1) .nein = .nichtGeregelt := by
  decide

/-- **Abs 1:** Inkrafttreten 1. Jänner 1991, Fehlbetrag 300 000 S. Am 31. Dezember 1991: Jahr 0, nichts nachzuholen; am 1. Jänner 1992: Jahr 1, 60 000 S genügen, 50 000 S nicht, 100 000 S `offen`, 300 000 S (voll) ja; am 1. Jänner 1996: Jahr 5, 300 000 S; am 31. Dezember 1995: Jahr 4, 240 000 S; am 1. Jänner 2000: weiter der volle Betrag. Mehr als der Fehlbetrag: unmöglich. Stichtag vor dem Inkrafttreten: Jahr 0. Inkrafttreten am 29. Februar 1992: der erste Jahrestag ist der 28. Februar 1993 (Klemmregel), am 27. Februar ist Jahr 1 noch nicht erreicht. -/
theorem abfertigung10_90_beispiele :
    jahre10_90 (kt 1991 1 1) (kt 1991 12 31) = 0 ∧ jahre10_90 (kt 1991 1 1) (kt 1992 1 1) = 1 ∧
    jahre10_90 (kt 1991 1 1) (kt 1995 12 31) = 4 ∧ jahre10_90 (kt 1991 1 1) (kt 1996 1 1) = 5 ∧
    jahre10_90 (kt 1991 1 1) (kt 1990 12 31) = 0 ∧ jahre10_90 (kt 1991 1 1) (kt 1989 6 1) = 0 ∧
    jahre10_90 (kt 1991 7 1) (kt 1993 1 1) = 1 ∧ jahre10_90 (kt 1991 7 1) (kt 1993 7 1) = 2 ∧
    jahre10_90 (kt 1991 7 1) (kt 1991 7 1) = 0 ∧
    jahre10_90 (kt 1992 2 29) (kt 1993 2 27) = 0 ∧ jahre10_90 (kt 1992 2 29) (kt 1993 2 28) = 1 ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1991 12 31) 300000 0 = some .ja ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1992 1 1) 300000 60000 = some .ja ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1992 1 1) 300000 59999 = some .nein ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1992 1 1) 300000 50000 = some .nein ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1992 1 1) 300000 100000 = some .offen ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1992 1 1) 300000 60001 = some .offen ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1992 1 1) 300000 300000 = some .ja ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1995 12 31) 300000 240000 = some .ja ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1995 12 31) 300000 239999 = some .nein ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1996 1 1) 300000 299999 = some .nein ∧
    abfertigung10_90 (kt 1991 1 1) (kt 2000 1 1) 300000 300000 = some .ja ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1992 1 1) 300000 300001 = none := by
  decide

/-- **Abs 1 Satz 2:** Abfertigungen: fünf Jahre; eine ähnliche, bei Inkrafttreten nachzuholende Verpflichtung: ebenso; nicht ähnlich: nicht geregelt; offen bleibt offen. -/
theorem fuenfJahre10_90_beispiele :
    fuenfJahre10_90 .abfertigung .nein .nein = .besteht ∧ fuenfJahre10_90 .andere .ja .ja = .besteht ∧
    fuenfJahre10_90 .andere .nein .ja = .nichtGeregelt ∧ fuenfJahre10_90 .andere .ja .nein = .nichtGeregelt ∧
    fuenfJahre10_90 .andere .offen .ja = .offen := by
  decide

/-- **Abs 2:** Erstes Geschäftsjahr der Anwendung ab 1. Jänner 1992: Ermittlung ab diesem, im Jahr davor nichts geregelt. Schätzung bei unverhältnismäßigem Aufwand; sonst nicht geregelt. -/
theorem ermittlung10_90_beispiele :
    ermittlung10_90 (kt 1992 1 1) (kt 1992 1 1) = .besteht ∧ ermittlung10_90 (kt 1992 1 1) (kt 1993 1 1) = .besteht ∧
    ermittlung10_90 (kt 1992 1 1) (kt 1991 12 31) = .nichtGeregelt ∧
    schaetzung10_90 .ja = .besteht ∧ schaetzung10_90 .nein = .nichtGeregelt ∧ schaetzung10_90 .offen = .offen := by
  decide

/-- **Abs 3 und 4, beidseitig:** Fehlbetrag 1000 − 400 = 600; zu viel ausgewiesen: 0. 20 Jahre zulässig, 21 nicht, 0 unmöglich. Fehlbetrag 100 über 3 Jahre: nach einem Jahr 33 oder 34 genügen, 32 nicht, 35 `offen`, 100 ja; über 21 Jahre: `nein`, voll nachgeholt `ja`. Angabe bei offenem Fehlbetrag; ohne nicht geregelt. Vor Ablauf voll einstellen zulässig, danach nicht geregelt. Unterschied nach einem Jahr 66 bis 67; RAP und Anhang nur bei vollem Einstellen geregelt. -/
theorem pension10_90_beispiele :
    fehlbetrag10_90 1000 400 = 600 ∧ fehlbetrag10_90 400 1000 = 0 ∧
    verteilung10_90 20 = some .besteht ∧ verteilung10_90 21 = some .ausgeschlossen ∧ verteilung10_90 0 = none ∧
    verteilung10_90 1 = some .besteht ∧
    pension10_90 100 3 1 33 = some .ja ∧ pension10_90 100 3 1 34 = some .ja ∧ pension10_90 100 3 1 32 = some .nein ∧
    pension10_90 100 3 1 35 = some .offen ∧ pension10_90 100 3 1 100 = some .ja ∧ pension10_90 100 3 3 100 = some .ja ∧
    pension10_90 100 3 3 99 = some .nein ∧
    pension10_90 100 20 1 5 = some .ja ∧ pension10_90 100 21 1 5 = some .nein ∧ pension10_90 100 21 1 101 = none ∧
    pension10_90 100 21 1 100 = some .ja ∧
    pension10_90 100 0 1 5 = none ∧ pension10_90 100 3 1 101 = none ∧
    angabe10_90 1 = .besteht ∧ angabe10_90 0 = .nichtGeregelt ∧
    vollEinstellen10_90 3 2 = .besteht ∧ vollEinstellen10_90 3 3 = .nichtGeregelt ∧
    unterschied10_90 100 3 1 = some (66, 67) ∧ unterschied10_90 100 3 3 = some (0, 0) ∧ unterschied10_90 100 0 1 = none ∧
    rap10_90 true = .besteht ∧ rap10_90 false = .nichtGeregelt ∧
    rapAnhang10_90 true = .besteht ∧ rapAnhang10_90 false = .nichtGeregelt := by
  decide

/-- **Abs 5 und 6:** Nicht zweifelsfrei zuzuordnen: Kapitalrücklage; zweifelsfrei: nicht geregelt; offen bleibt offen. Auflösung von 150 aus 100, 80, 50: 100 und 50; von 100: aus dem ersten; von 230: alle; von 231: unmöglich; 0 aus nichts: nichts. Abs 6: Kapitalgesellschaft, Zugang 7 Jahre vorher genau, 8 näherungsweise, 1 genau, im ersten Jahr nicht erfasst; andere Kaufleute: Satz 1 nicht, Satz 2 für frühere Zugänge kein Ausweis. -/
theorem ruecklagen10_90_beispiele :
    kapitalruecklage10_90 .nein = .besteht ∧ kapitalruecklage10_90 .ja = .nichtGeregelt ∧
    kapitalruecklage10_90 .offen = .offen ∧
    aufloesung10_90 [100, 80, 50] 150 = some [100, 50, 0] ∧ aufloesung10_90 [100, 80, 50] 100 = some [100, 0, 0] ∧
    aufloesung10_90 [100, 80, 50] 101 = some [100, 1, 0] ∧
    aufloesung10_90 [100, 80, 50] 230 = some [100, 80, 50] ∧ aufloesung10_90 [100, 80, 50] 231 = none ∧
    aufloesung10_90 [] 0 = some [] ∧ aufloesung10_90 [] 1 = none ∧
    stand6_10_90 true 7 = .genau ∧ stand6_10_90 true 8 = .naeherungsweise ∧ stand6_10_90 true 1 = .genau ∧
    stand6_10_90 true 0 = .nichtErfasst ∧ stand6_10_90 false 3 = .nichtErfasst ∧
    ausweis6_10_90 false 1 = .ausgeschlossen ∧ ausweis6_10_90 false 0 = .nichtGeregelt ∧
    ausweis6_10_90 true 1 = .nichtGeregelt := by
  decide

/-- **Abs 7:** Erstes Geschäftsjahr der Anwendung ab 1. Jänner 1992: keine Vorjahreszahlen nötig; im folgenden Geschäftsjahr und im Jahr davor sagt Abs 7 nichts. -/
theorem vorjahreszahlen10_90_beispiele :
    vorjahreszahlen10_90 (kt 1992 1 1) (kt 1992 1 1) = .ausgeschlossen ∧
    vorjahreszahlen10_90 (kt 1992 1 1) (kt 1993 1 1) = .nichtGeregelt ∧
    vorjahreszahlen10_90 (kt 1992 1 1) (kt 1991 1 1) = .nichtGeregelt := by
  decide

/-- **Abs 8 und 9, beidseitig:** Kalenderjahr als Geschäftsjahr. 1994: Größenordnungen wirksam, wenn die Merkmale enthalten sind; 1993: Abs 8 sagt nichts; 1995: nur in der Gegenlesart; 1996: Abs 8 sagt nichts, Abs 9 wendet die Kennzahlen an; 1995 schließt Abs 9 sie aus. Geschäftsjahr ab 1. Juli 1994 nach einem ab 1. Jänner 1994: nicht das erste. Vorjahr nicht früher: unmöglich. -/
theorem groessen8_10_90_beispiele :
    groessen8_10_90 .wortlaut (kt 1993 1 1) (kt 1994 1 1) .ja = some .besteht ∧
    groessen8_10_90 .wortlaut (kt 1993 1 1) (kt 1994 1 1) .nein = some .nichtGeregelt ∧
    groessen8_10_90 .wortlaut (kt 1993 1 1) (kt 1994 1 1) .offen = some .offen ∧
    groessen8_10_90 .wortlaut (kt 1992 1 1) (kt 1993 1 1) .ja = some .nichtGeregelt ∧
    groessen8_10_90 .wortlaut (kt 1993 12 31) (kt 1994 1 1) .ja = some .besteht ∧
    groessen8_10_90 .wortlaut (kt 1992 12 31) (kt 1993 12 31) .ja = some .nichtGeregelt ∧
    groessen8_10_90 .wortlaut (kt 1994 1 1) (kt 1994 7 1) .ja = some .nichtGeregelt ∧
    groessen8_10_90 .bisAbs9 (kt 1994 1 1) (kt 1994 7 1) .ja = some .besteht ∧
    groessen8_10_90 .bisAbs9 (kt 1994 1 1) (kt 1995 12 31) .ja = some .besteht ∧
    groessen8_10_90 .bisAbs9 (kt 1995 1 1) (kt 1996 1 1) .ja = some .nichtGeregelt ∧
    groessen8_10_90 .wortlaut (kt 1994 1 1) (kt 1994 1 1) .ja = none ∧
    groessen8_10_90 .wortlaut (kt 1995 1 1) (kt 1994 1 1) .ja = none ∧
    kennzahlen9_10_90 (kt 1996 1 1) .ja = .besteht ∧ kennzahlen9_10_90 (kt 1996 1 1) .nein = .nichtGeregelt ∧
    kennzahlen9_10_90 (kt 1995 12 31) .ja = .ausgeschlossen := by
  decide

/-- **Abs 8 Z 1 und 2, beidseitig:** Die Größenordnungen treffen zu, wenn mindestens zwei der drei Werte sie nicht überschreiten; mit zwei überschrittenen Werten treffen sie nicht zu. -/
theorem zutreffen8_10_90_beispiele :
    zutreffen8_10_90 z1_8_10_90 500000000 1000000000 5000 = true ∧
    zutreffen8_10_90 z1_8_10_90 500000001 1000000000 5000 = false ∧
    zutreffen8_10_90 z1_8_10_90 600000000 1000000001 1000 = false ∧
    zutreffen8_10_90 z1_8_10_90 600000000 0 1000 = true ∧
    zutreffen8_10_90 z1_8_10_90 0 1000000001 1001 = false ∧
    zutreffen8_10_90 z2_8_10_90 420000000 840000000 5000 = true ∧
    zutreffen8_10_90 z2_8_10_90 420000001 840000000 5000 = false ∧
    zutreffen8_10_90 z2_8_10_90 420000001 840000000 1000 = true ∧
    zutreffen8_10_90 z2_8_10_90 420000001 840000001 1000 = false ∧
    zutreffen8_10_90 z2_8_10_90 0 840000001 1001 = false ∧
    zutreffen8_10_90 z2_8_10_90 420000001 0 1001 = false := by
  decide

/-- **Abs 8:** Die beiden Lesarten weichen für das Geschäftsjahr 1995 ab und stimmen für das erste Geschäftsjahr nach dem 31. Dezember 1993 überein. -/
theorem lesarten8_10_90 :
    groessen8_10_90 .wortlaut (kt 1994 1 1) (kt 1995 1 1) .ja = some .nichtGeregelt ∧
    groessen8_10_90 .bisAbs9 (kt 1994 1 1) (kt 1995 1 1) .ja = some .besteht ∧
    (∀ (v b : KalenderTag) (w : Wertung), Datum.lt ⟨1993, 12, 31⟩ v.val = false →
      groessen8_10_90 .wortlaut v b w = groessen8_10_90 .bisAbs9 v b w) := by
  refine ⟨by decide, by decide, ?_⟩
  intro v b w h
  simp [groessen8_10_90, h]

/-- **Abs 10:** Früher prüfungspflichtig, zwei Merkmale in beiden Jahren überschritten: Geschäftsjahr ab 1. Jänner 1992 prüfen; für das ab 31. Dezember 1991 sagt Abs 10 nichts. Nur in einem Jahr, nur ein Merkmal oder nicht früher prüfungspflichtig: nicht geregelt. Vier Merkmale: unmöglich. § 278 bei kleiner AG unter denselben Voraussetzungen; ohne sie nicht geregelt. -/
theorem pruefung10_90_beispiele :
    pruefung10_90 true 2 2 (kt 1992 1 1) = some .besteht ∧ pruefung10_90 true 3 3 (kt 1992 1 1) = some .besteht ∧
    pruefung10_90 true 2 2 (kt 1991 12 31) = some .nichtGeregelt ∧
    pruefung10_90 true 1 2 (kt 1992 1 1) = some .nichtGeregelt ∧ pruefung10_90 true 2 1 (kt 1992 1 1) = some .nichtGeregelt ∧
    pruefung10_90 false 3 3 (kt 1992 1 1) = some .nichtGeregelt ∧
    pruefung10_90 true 4 2 (kt 1992 1 1) = none ∧ pruefung10_90 true 2 4 (kt 1992 1 1) = none ∧
    p278_10_90 true true 2 2 = some .besteht ∧ p278_10_90 false true 2 2 = some .nichtGeregelt ∧
    p278_10_90 true false 2 2 = some .nichtGeregelt ∧ p278_10_90 true true 1 2 = some .nichtGeregelt ∧
    p278_10_90 true true 2 1 = some .nichtGeregelt ∧ p278_10_90 true true 4 2 = none ∧ p278_10_90 true true 2 4 = none ∧
    p278_10_90 true true 3 2 = some .besteht ∧ p278_10_90 true true 2 3 = some .besteht := by
  decide

/-- **Abs 12 bis 14:** Buchwerte bei erstmaliger Anwendung und nicht feststellbaren Kosten übernehmbar, für Anlagevermögen und Ingangsetzungsaufwand, nicht für Anderes; nicht erstmalig: nicht geregelt. Anhangangabe nur für angewendete Kapitalgesellschaft. Wertansatz für am Übergangsstichtag 1. Jänner 1992 bestehende: beibehaltbar; danach entstanden oder davor abgegangen: nicht geregelt; Abgang vor Entstehung: unmöglich; Entstehung und Abgang am selben Tag vor dem Stichtag: nicht geregelt; Entstehung am Stichtag: beibehaltbar. Satzung: ab Inkrafttreten gilt das Gesetz, davor nicht geregelt. -/
theorem abs12_14_10_90_beispiele :
    buchwert10_90 .anlagevermoegen true .ja = .besteht ∧ buchwert10_90 .ingangsetzung true .ja = .besteht ∧
    buchwert10_90 .anderer true .ja = .nichtGeregelt ∧ buchwert10_90 .anlagevermoegen false .ja = .nichtGeregelt ∧
    buchwert10_90 .anlagevermoegen true .nein = .nichtGeregelt ∧ buchwert10_90 .ingangsetzung true .offen = .offen ∧
    anhang12_10_90 true true = .besteht ∧ anhang12_10_90 false true = .nichtGeregelt ∧
    anhang12_10_90 true false = .nichtGeregelt ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1990 6 1) none = some .besteht ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1992 1 1) none = some .besteht ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1992 1 2) none = some .nichtGeregelt ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1990 6 1) (some (kt 1992 1 2)) = some .besteht ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1990 6 1) (some (kt 1992 1 1)) = some .nichtGeregelt ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1992 1 2) (some (kt 1992 3 1)) = some .nichtGeregelt ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1990 6 1) (some (kt 1990 5 31)) = none ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1991 6 1) (some (kt 1991 6 1)) = some .nichtGeregelt ∧
    wertansatz10_90 (kt 1992 1 1) (kt 1992 1 1) (some (kt 1992 3 1)) = some .besteht ∧
    satzung10_90 (kt 1991 1 1) (kt 1991 1 1) .ja = .besteht ∧ satzung10_90 (kt 1991 1 1) (kt 1990 12 31) .ja = .nichtGeregelt ∧
    satzung10_90 (kt 1991 1 1) (kt 1991 1 1) .nein = .nichtGeregelt ∧ satzung10_90 (kt 1991 1 1) (kt 1991 1 1) .offen = .offen := by
  decide

/-- **Abgleich mit `UGB.PassivpostenWertansaetze` (§ 211):** Gebotene Abfertigungsrückstellung aus `ansatz .abfertigung` (versicherungsmathematisch, 400 im Beispiel des Moduls), ausgewiesen 100: Fehlbetrag 300, nach einem Jahr 60 nachgeholt genügt. -/
theorem abfertigung10_90_und_211 :
    UGB.PassivpostenWertansaetze.ansatz .abfertigung UGB.PassivpostenWertansaetze.beispielBetraege false = 400 ∧
    fehlbetrag10_90 (UGB.PassivpostenWertansaetze.ansatz .abfertigung UGB.PassivpostenWertansaetze.beispielBetraege false) 100 = 300 ∧
    abfertigung10_90 (kt 1991 1 1) (kt 1992 1 1) 300 60 = some .ja := by
  decide

/-- **Abgleich mit `UGB.KonzernabschlussPflicht` (§ 246):** Abs 8 nennt 1000 Arbeitnehmer, § 246 Abs 1 Z 1 bis 2023 und ab 2024 250. Mit 600 Arbeitnehmern, zu großer Bilanzsumme und kleinem Umsatz trifft die Größenordnung des Abs 8 Z 1 zu, die geltende nicht (Beträge je in ihrer Währung, nicht umgerechnet). -/
theorem groessen8_10_90_und_246 :
    z1_8_10_90.arbeitnehmer = 1000 ∧ z2_8_10_90.arbeitnehmer = 1000 ∧
    UGB.KonzernabschlussPflicht.bruttoBis2023.arbeitnehmer = 250 ∧ UGB.KonzernabschlussPflicht.bruttoAb2024.arbeitnehmer = 250 ∧
    zutreffen8_10_90 z1_8_10_90 600000000 0 600 = true ∧
    UGB.KonzernabschlussPflicht.merkmaleZutreffen UGB.KonzernabschlussPflicht.bruttoAb2024 6000000000 0 600 = false := by
  decide

/-- **Abgleich mit `UGB.AbschlusspruefungPflichtBestellung` (§ 268):** Eine GmbH, die zwei Merkmale des § 221 (Kleingrenzen) überschreitet, ist mittelgroß und nach § 268 zu prüfen; nach Abs 10 bei früherer Prüfungspflicht ab 1992 ebenso. Eine kleine GmbH ohne Aufsichtsrat ist nicht zu prüfen; Abs 10 sagt für sie nichts. -/
theorem pruefung10_90_und_268 :
    UGB.Rechnungslegung.zaehlKlein { bilanzsumme := 7000000, umsatz := 13000000, arbeitnehmer := 10 } = 2 ∧
    UGB.Rechnungslegung.klasse { bilanzsumme := 7000000, umsatz := 13000000, arbeitnehmer := 10 } = .mittel ∧
    UGB.AbschlusspruefungPflichtBestellung.abschlussPruefungspflicht true true false false .mittel = true ∧
    pruefung10_90 true 2 2 (kt 1992 1 1) = some .besteht ∧
    UGB.Rechnungslegung.zaehlKlein { bilanzsumme := 100000, umsatz := 100000, arbeitnehmer := 2 } = 0 ∧
    UGB.AbschlusspruefungPflichtBestellung.abschlussPruefungspflicht true true false false .klein = false ∧
    pruefung10_90 true 0 0 (kt 1992 1 1) = some .nichtGeregelt := by
  decide

/-- **Abgleich mit `GmbHG.Gesellschaftsvertrag4` (§ 4 Abs 2):** Eine dem Gesetz widersprechende Bestimmung ist nach § 4 Abs 2 ohne Wirkung (`ausgeschlossen`); nach Abs 14 gelten ab dem Inkrafttreten die gesetzlichen Bestimmungen (`besteht`). Ohne Widerspruch sagen beide nichts; offen bleibt offen. -/
theorem satzung10_90_und_4 :
    Gesellschaftsvertrag4.bestimmungWiderDasGesetz4 .ja = .ausgeschlossen ∧ satzung10_90 (kt 1991 1 1) (kt 1992 1 1) .ja = .besteht ∧
    Gesellschaftsvertrag4.bestimmungWiderDasGesetz4 .nein = .nichtGeregelt ∧ satzung10_90 (kt 1991 1 1) (kt 1992 1 1) .nein = .nichtGeregelt ∧
    Gesellschaftsvertrag4.bestimmungWiderDasGesetz4 .offen = .offen ∧ satzung10_90 (kt 1991 1 1) (kt 1992 1 1) .offen = .offen := by
  decide

end AustrianLawLean.GmbHG.Uebergang1990
