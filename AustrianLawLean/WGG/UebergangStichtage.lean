import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.AnwendungSchlussbestimmung
import AustrianLawLean.WGG.Entgelt
import AustrianLawLean.WGG.Finanzierungsbeitrag
import AustrianLawLean.WGG.UebergangBestand

/-!
# Stichtagsregeln des § 39 WGG ab der Novelle 2002 und davor (Abs 21 bis 40)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 39 (`NOR40268886`).

Zitate:
* **§ 39 WGG (Auszug):**
  * § 39 Abs 21: „Die §§ 15b bis f gelten, nach Maßgabe der Bestimmungen der Abs. 21a und 21b, für alle Fälle einer nachträglichen Übertragung in das Eigentum (Miteigentum, Wohnungseigentum) nach dem 31. Dezember 2001.“
  * § 39 Abs 21a: „Der Mieter oder sonstige Nutzungsberechtigte einer nach dem 31. Dezember 1993 aus öffentlichen Mitteln geförderten Wohnung (Geschäftsraum) erwirbt einen Anspruch auf nachträgliche Übertragung in das Wohnungseigentum gemäß § 15c lit. a Z 1, wenn die Bauvereinigung die auf seine Wohnung (Geschäftsraum) im Zeitpunkt des Bezugs der Baulichkeit entfallenden Grundkosten zum überwiegenden Teil innerhalb der ersten drei Jahre ab erstmaligen Bezug neben dem Entgelt eingehoben hat. Bei einer nach dem 31. August 1999 bis zum 30. Juni 2000 aus öffentlichen Mitteln geförderten Wohnung beträgt diese Frist fünf statt drei Jahre; überdies darf die Bauvereinigung für einen Übertragungsanspruch verhindernde Stundungen bei sonstiger Rückzahlungspflicht während der ersten fünf Jahre dem Mieter oder sonstigen Nutzungsberechtigten keine Zinsen verrechnen.“
  * § 39 Abs 21b: „Hat der Mieter oder sonstige Nutzungsberechtigte auf Grund einer Einladung der Bauvereinigung fristgerecht, spätestens bis 30. Juni 2002, einen Antrag gemäß § 15c Abs. 1 in der Fassung BGBl. I Nr. 47/2001 gestellt, sind die entsprechenden Bestimmungen der §§ 15b, 15c und 39 Abs. 21 in der Fassung BGBl. I Nr. 47/2001 anstelle der Preisregelung gemäß § 15d weiterhin anzuwenden und sind Grundlage der Erklärung gemäß § 15e Abs. 3.“
  * § 39 Abs 21c: „Erfolgte eine Einladung gemäß § 15c Abs. 1 in der Fassung BGBl. I Nr. 47/2001 bis zum 30. Juni 2002, ist § 7 Abs. 3 Z 6a in der Fassung BGBl. I Nr. 47/2001 weiterhin anzuwenden.“
  * § 39 Abs 23 Satz 1: „§ 7 Abs. 7 in der Fassung BGBl. I Nr. 147/1999 ist auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 1997 begonnen haben.“
  * § 39 Abs 27: „Abweichend von § 17 Abs. 1 gilt für den Fall der Auflösung eines Miet- oder sonstigen Nutzungsverhältnisses in Baulichkeiten, die vor dem 1. Juli 2000 bezogen worden sind:“
  * § 39 Abs 27 lit a: „der Mieter oder sonstige Nutzungsberechtigte hat bis 31. Dezember 2000 Anspruch auf Rückzahlung der von ihm neben dem Entgelt geleisteten Beträge im Ausmaß gemäß § 17 Abs. 4 in der bis 30. Juni 2000 geltenden Fassung,“
  * § 39 Abs 27 lit b: „ab dem 1. Jänner 2001 vermindert um eine Abschreibung von 1 vH pro Jahr.“
  * § 39 Abs 31 lit a: „ist für den Zeitraum bis 31. Dezember 2006 eine Schlussabrechnung gemäß § 19b spätestens bis zum 30. Juni 2007 zu legen; die § 14 Abs. 2b, § 14d Abs. 1a, §§ 14e, 14f, 19a, 19c und 19d sind ab 1. Jänner 2007 anzuwenden;“
  * § 39 Abs 31 lit b: „ist im Rahmen dieser Schlussabrechnung § 19b dergestalt anzuwenden, dass bei Abrechnung der Erhaltungs- und Verbesserungsbeiträge auch die bisher im Sinne des § 14d Abs. 1a geleisteten Beiträge zur Rücklage zu berücksichtigen sind; für Einwendungen gegen diese Abrechnung wird die Frist des § 19 Abs. 1 letzter Satz um weitere sechs Monate verlängert.“
  * § 39 Abs 32: „Die mit 31. Dezember 2015 geltenden Regelungen über die Wertsicherung der Beträge in den §§ 13 Abs. 6, 14 Abs. 7a, 14d Abs. 2 und 39 Abs. 18 sind ab 1. Jänner 2016 nicht mehr anzuwenden.“
  * § 39 Abs 33 Satz 1: „Die in § 14d Abs. 2 vorgesehenen, mit 30. Juni 2016 geltenden Beträge können je Baulichkeit bis 31. Dezember 2018 weiter verrechnet werden, wenn in der Abrechnung gemäß § 19 über die Erhaltungs- und Verbesserungsbeiträge des Jahres 2015 ein Negativsaldo ausgewiesen worden ist.“
  * § 39 Abs 33 Satz 2: „Für alle mit 30. Juni 2016 nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge ist § 14d Abs. 4 in der Fassung BGBl. I Nr. 157/2015 anzuwenden.“
  * § 39 Abs 35 Satz 1: „§ 10 Abs. 1 und 6 sind erstmals auf die Erstellung von Jahresabschlüssen für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2015 beginnen.“
  * § 39 Abs 35 Satz 2: „Dabei ist der Saldo nach § 10 Abs. 6 zum Abschluss des Geschäftsjahres zu ermitteln und im Fall eines positiven Saldos eine „zweckgebundene Rücklage für Kostendeckung“ zu bilden, wobei eine im Vorjahresabschluss bestehende „Bewertungsreserve aufgrund von Entschuldungen“ unmittelbar in die zweckgebundene Rücklage für Kostendeckung einzustellen ist (§ 906 Abs. 31 UGB).“
  * § 39 Abs 35 Satz 3: „Ein im Fall eines nach Berücksichtigung der „Bewertungsreserve aufgrund von Entschuldungen“ im Geschäftsjahr verbleibender negativer Saldo ist mit den freien Rücklagen zu verrechnen.“
  * § 39 Abs 35 Satz 4: „Im Vorjahresabschluss bestehende „Fehlbeträge aufgrund von Entschuldungen“ sind zu Beginn des nachfolgenden Geschäftsjahres mit den freien Rücklagen zu verrechnen.“
  * § 39 Abs 36 Satz 1: „§ 7 Abs. 7, idF BGBl. I Nr. 85/2019, ist für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2018 beginnen.“
  * § 39 Abs 36 Satz 2: „§ 10a Abs. 1 lit. d, idF BGBl. I Nr. 85/2019, ist auf Veräußerungen von mehr als drei Objekten in noch nicht fertiggestellten Baulichkeiten dann nicht anzuwenden, wenn zum Zeitpunkt dessen Inkrafttretens bestehende schriftliche Vorverträge oder schriftlich pönalisierte Kaufanbote binnen drei Monaten dem zuständigen Revisionsverband angezeigt werden und der Baubeginn spätestens bis zum 31. Dezember 2020 erfolgt.“
  * § 39 Abs 36 Satz 3: „§ 14 Abs. 2 und § 14d Abs. 5, jeweils idF BGBl. I Nr. 85/2019, sind auf alle ab deren Inkrafttreten bereits anhängig gemachten Verfahren anzuwenden.“
  * § 39 Abs 39: „Die §§ 13 Abs. 6, 14 Abs. 7a, 14d Abs. 2 und 39 Abs. 18 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 176/2023 sind für alle Valorisierungen nach Inkrafttreten dieses Gesetzes anzuwenden und gelten ungeachtet bisheriger vertraglicher Vereinbarungen.“
  * § 39 Abs 40: „Die §§ 13 Abs. 6, 14 Abs. 7a, 14d Abs. 2 und 39 Abs. 18 Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 12/2025 sind für alle Valorisierungen nach Inkrafttreten dieses Gesetzes anzuwenden und gelten ungeachtet bisheriger vertraglicher Vereinbarungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „WGG §39“ (31 Treffer, die ersten 10 gelesen; die Entscheidungen zum Altbau stehen in `WGG.UebergangAltbau`):
* **OGH RS0133453** (`ECLI:AT:OGH0002:2021:RS0133453`): »Gemäß § 39 Abs 33 Satz 2 WGG iVm § 14d Abs 4 WGG idF BGBl I Nr 157/2015 hat die Bauvereinigung alle bis zum 30. 6. 2016 eingehobenen und nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge, auch jene der Grundstufe, unverzüglich zuzüglich der gesetzlichen Verzinsung (§ 1000 ABGB) zurückzuerstatten, wenn sie diese nicht innerhalb einer Frist von 20 Kalenderjahren ab deren Einhebung zur Finanzierung einer Erhaltungs- oder Verbesserungsarbeit verwendet hat oder verwendet.« (`rueckerstattung33`).
* **LG Wiener Neustadt RWN0000020** (`ECLI:AT:LG00239:2016:RWN0000020`, Landesgericht, nicht bindend): »zum 31.12.2000 eine "Bilanz" zu erstellen« (Abs 27; `rueckzahlung27` rechnet ab dem Betrag zum 31. Dezember 2000).
* **OGH RS0119648** (`ECLI:AT:OGH0002:2004:RS0119648`): »Grundsätzlich gilt die in § 15c lit b nF WGG enthaltene Neuregelung über den Anspruch auf Übertragung in das Wohnungseigentum auf Grund eines verbindlichen Angebots der Bauvereinigung (also auf rechtsgeschäftlicher Basis) seit dem 1. 1. 2002« (zu Abs 21).
* Nicht zu diesen Absätzen oder zum früheren Recht und darum nicht modelliert: RS0083274, RS0108936, RS0083878 (Rechtslage vor dem 2. WÄG bzw. Gesetz von 1940), RS0128168 (§ 23 Abs 2).

VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne Entscheidung im Gelesenen:**
* Abs 32 schaltet ab 1. Jänner 2016 nur die am 31. Dezember 2015 geltende Wertsicherung ab; die neuen Fassungen der §§ 13 Abs 6,
  14 Abs 7a, 14d Abs 2 und 39 Abs 18 beginnen nach Art 4 Abs 1q am 1. Juli 2016 (`WGG.Inkrafttreten`). Daraus folgt, dass bis dahin
  die alten Beträge ohne weitere Anpassung gelten (Folgerung, keine Entscheidung gelesen; die Kundmachung BGBl. I Nr. 157/2015 ist
  nicht gelesen).
* Abs 36 Satz 3 sagt ‚ab deren Inkrafttreten bereits anhängig gemachten‘. Lesart A: nur die ab 1. August 2019 anhängig
  gemachten (‚bereits‘ läuft dann leer). Lesart B: ab diesem Tag auch die schon anhängigen. Später eingebrachte sind nach beiden
  erfasst, schon anhängige sind offen.
* Abs 36 Satz 2 sagt ‚binnen drei Monaten‘; ob der 1. November 2019 noch dazugehört und ob dieser Feiertag die Anzeige nach § 903
  Satz 3 ABGB auf den 4. November verschiebt, ist offen gehalten.
* Abs 21b (‚spätestens bis 30. Juni 2002‘, Sonntag) und Abs 31 lit a (‚bis zum 30. Juni 2007‘, Samstag) nennen feste
  Kalendertage. § 903 Satz 3 ABGB verschiebt den letzten Tag einer Frist; ob er auch hier gilt, ist eine Lesart: an den
  verschobenen Tagen offen. Abs 21c und Abs 36 Satz 2 zum Baubeginn knüpfen an eine Tatsache bis zu einem Tag, dort rückt
  nichts.
* Abs 27 lit b sagt nicht, ob Teiljahre zählen; gerechnet sind vollendete Jahre wie in `WGG.Finanzierungsbeitrag`.

## Befunde

* **Der Betrag zum 31. Dezember 2000 sinkt ab 2001 um 1 vH je vollendetem Jahr (`rueckzahlung27_grenzen`):** Bis zum 31. Dezember 2000 gilt der nach der alten Fassung berechnete Betrag.
* **Die Novellen 2023 und 2025 gelten für Valorisierungen nach ihrem Inkrafttreten auch gegen Verträge (`valorisierung3940_faelle`).**
* **Ein Rücklagenbeitrag zählt in der Schlussabrechnung zu den verwendeten Beträgen (`abrechnung31_lit_b`):** Das ist eine Lesart von ‚zu berücksichtigen‘.

**Annahmen:** (1) Die Inkrafttretenstage der Novellen sind die in `WGG.Inkrafttreten` und `WGG.VorkaufsrechtDifferenzbetrag` verwendeten (BGBl. I Nr. 85/2019: 1. August 2019). (2) Beträge in Cent, Salden als ganze Zahlen mit Vorzeichen. (3) Die alte Berechnung des § 17 Abs 4 vor dem 1. Juli 2000 ist Eingabe. (4) Der Antrag nach Abs 21b ist der auf Einladung gestellte; die in der Einladung gesetzte Frist gilt als gewahrt.

## Nicht modelliert

* @nicht-modelliert p39/abs23/satz2: RIS-Anmerkung, dass Abs 24 aufgehoben ist.
* @nicht-modelliert p39/abs28: Buchmäßige Darstellung der Rückzahlungsverpflichtungen des Abs 27 im Jahresabschluss (Bilanzausweis ohne Rechenregel).

## Mutationstest

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 87 gültig, 83 getötet, 4 überlebt, gleichwertig (rechnerisches Ende auf dem Nachbartag mit demselben verschobenen Ende).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39 Abs 21 bis 40 WGG, OGH RS0133453, RS0119648, LG RWN0000020 | `rueckzahlung27_grenzen`, `schlussabrechnung31_frist`, `abrechnung31_lit_b`, `valorisierung3940_faelle`

namespace AustrianLawLean.WGG.UebergangStichtage

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.AnwendungSchlussbestimmung (Massgabe anhaengigAm)
open AustrianLawLean.WGG.UebergangBestand (fristBis)

/-- Der Tag, an dem die Novelle BGBl. I Nr. 85/2019 in Kraft trat (RIS-Metadaten, wie in `WGG.Eigentum`). -/
def inkrafttreten2019 : Datum := ⟨2019, 8, 1⟩

/-! ## Abs 21 bis 21c: nachträgliche Übertragung (Abs 21a in `WGG.Eigentum`) -/

/-- Abs 21: §§ 15b bis 15f gelten für nachträgliche Übertragungen nach dem 31. Dezember 2001; zu früheren sagt der Absatz nichts.

    @key p39/abs21 -/
def paragrafen15Gelten21 (uebertragung : Datum) : Massgabe :=
  if Datum.lt ⟨2001, 12, 31⟩ uebertragung then .neu else .nichtGeregelt

/-- Abs 21b: Wurde auf Einladung bis 30. Juni 2002 fristgerecht ein Antrag nach § 15c Abs 1 idF BGBl. I Nr. 47/2001 gestellt, gelten
    die alten Preisbestimmungen anstelle des § 15d (`bisherig`); sonst sagt der Absatz nichts. `antrag`: der Tag des auf Einladung
    gestellten Antrags, die kürzere Frist der Einladung gilt als gewahrt; `none`: kein solcher Antrag. Der 30. Juni 2002 ist ein
    Sonntag; ob ein fester Kalendertag nach § 903 Satz 3 ABGB rückt, ist eine Lesart (am 1. Juli 2002 offen).

    @key p39/abs21b -/
def preisregel21b (antrag : Option Datum) : Massgabe :=
  match antrag with
  | some t =>
    match fristBis ⟨2002, 7, 1⟩ ⟨2002, 6, 30⟩ t with
    | .ja => .bisherig
    | .offen => .offen
    | .nein => .nichtGeregelt
  | none => .nichtGeregelt

/-- Abs 21c: Bei Einladung bis 30. Juni 2002 gilt § 7 Abs 3 Z 6a idF 2001 weiter.

    @key p39/abs21c -/
def par7Abs3Z6aAlt21c (einladung : Datum) : Wertung := if Datum.le einladung ⟨2002, 6, 30⟩ then .ja else .offen

/-! ## Abs 23 und 36 Satz 1: § 7 Abs 7 -/

/-- Welche Fassung des § 7 Abs 7 für ein Geschäftsjahr gilt. -/
inductive Fassung7Abs7 where
  | idF2019
  | idF1999
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die eine Regel: ab Geschäftsjahren mit Beginn nach dem 31. Dezember 2018 idF BGBl. I Nr. 85/2019 (Abs 36 Satz 1), nach dem
    31. Dezember 1997 idF BGBl. I Nr. 147/1999 (Abs 23 Satz 1).

    @key p39/abs23/satz1 p39/abs36/satz1 -/
def fassung7Abs7 (geschaeftsjahrBeginn : Datum) : Fassung7Abs7 :=
  if Datum.lt ⟨2018, 12, 31⟩ geschaeftsjahrBeginn then .idF2019
  else if Datum.lt ⟨1997, 12, 31⟩ geschaeftsjahrBeginn then .idF1999
  else .nichtGeregelt

/-! ## Abs 27: Rückzahlung bei Altbezug -/

/-- Die Zahl der vollendeten Jahre seit dem 1. Jänner 2001 (0 bis zum 31. Dezember 2001). -/
def jahreSeit2001 (aufloesung : Datum) : Nat := aufloesung.jahr - 2001

/-- Abs 27: Rückzahlung in Cent bei Auflösung in einer vor dem 1. Juli 2000 bezogenen Baulichkeit. `betragAlt` ist der nach
    § 17 Abs 4 in der bis 30. Juni 2000 geltenden Fassung zum 31. Dezember 2000 (bei früherer Auflösung: zur Auflösung)
    berechnete Betrag. Ab 1. Jänner 2001 1 vH je vollendetem Jahr weniger. Welches Recht gilt, entscheidet
    `WGG.Finanzierungsbeitrag.regime17`; `none`, wenn Abs 27 nicht gilt oder das offen ist.

    @key p39/abs27/satz1 p39/abs27/lita p39/abs27/litb -/
def rueckzahlung27 (bewilligungsjahr : Nat) (bezug : Option Datum) (aufloesung : Datum) (betragAltCent : Nat) : Option Nat :=
  match WGG.Finanzierungsbeitrag.regime17 bewilligungsjahr bezug with
  | .abs27 => some (WGG.Finanzierungsbeitrag.restNachAbschreibung betragAltCent (jahreSeit2001 aufloesung))
  | _ => none

/-! ## Abs 31: vor 2007 begründetes Wohnungseigentum -/

/-- Abs 31 lit a erster Halbsatz: Ist die Schlussabrechnung für die Zeit bis 31. Dezember 2006 rechtzeitig gelegt (‚spätestens
    bis zum 30. Juni 2007‘)? Der Tag ist ein Samstag; ob der feste Kalendertag nach § 903 Satz 3 ABGB rückt, ist eine Lesart (am
    1. und 2. Juli 2007 offen). `none`: Wohnungseigentum nicht vor 2007 begründet, der Absatz verlangt nichts.

    @key p39/abs31/lita -/
def schlussabrechnungRechtzeitig31 (begruendung gelegt : Datum) : Option Wertung :=
  if Datum.lt begruendung ⟨2007, 1, 1⟩ then some (fristBis ⟨2007, 7, 1⟩ ⟨2007, 6, 30⟩ gelegt) else none

/-- Abs 31 lit a zweiter Halbsatz: Ab wann gelten § 14 Abs 2b, § 14d Abs 1a, §§ 14e, 14f, 19a, 19c und 19d für vor dem 1. Jänner
    2007 begründetes Wohnungseigentum? Ab diesem Tag; davor und für später begründetes ordnet lit a nichts an.

    @key p39/abs31/satz1 p39/abs31/lita -/
def anwendbar31 (begruendung tag : Datum) : Massgabe :=
  if Datum.lt begruendung ⟨2007, 1, 1⟩ && Datum.le ⟨2007, 1, 1⟩ tag then .neu else .nichtGeregelt

/-- Abs 31 lit b erster Halbsatz (Lesart): Zu den in der Schlussabrechnung zu berücksichtigenden Erhaltungs- und
    Verbesserungsbeiträgen zählen die bisher geleisteten Rücklagenbeiträge im Sinn des § 14d Abs 1a: der nicht verbrauchte Rest in
    Cent (`none`: nicht der Fall des Abs 31).

    @key p39/abs31/litb -/
def restNachSchlussabrechnung31 (begruendung : Datum) (beitraegeCent verwendetCent ruecklageBeitragCent : Nat) : Option Nat :=
  if Datum.lt begruendung ⟨2007, 1, 1⟩ then some (beitraegeCent - (verwendetCent + ruecklageBeitragCent)) else none

/-! ## Abs 32 und 33: Wertsicherung und Beträge des § 14d -/

/-- Abs 32: Dürfen die am 31. Dezember 2015 geltenden Wertsicherungsregeln am Tag noch angewendet werden? Ab 1. Jänner 2016 nicht;
    für davor sagt der Absatz nichts.

    @key p39/abs32 -/
def alteWertsicherungAnwendbar32 (tag : Datum) : Wertung := if Datum.le ⟨2016, 1, 1⟩ tag then .nein else .offen

/-- Abs 33 Satz 1: Dürfen die am 30. Juni 2016 geltenden Beträge des § 14d Abs 2 am Tag weiter verrechnet werden? Nach dem 30. Juni
    2016 bis 31. Dezember 2018 bei ausgewiesenem Negativsaldo der Abrechnung 2015; nach 2018 nicht mehr; sonst sagt der Satz
    nichts.

    @key p39/abs33/satz1 -/
def betraege2016Weiter33 (negativsaldo2015 : Bool) (tag : Datum) : Wertung :=
  if Datum.le ⟨2019, 1, 1⟩ tag then .nein
  else if negativsaldo2015 && Datum.lt ⟨2016, 6, 30⟩ tag then .ja
  else .offen

/-- Abs 33 Satz 2: Für am 30. Juni 2016 nicht verbrauchte Beiträge gilt § 14d Abs 4 idF 157/2015: zurückzuerstatten, wenn nicht
    binnen 20 Kalenderjahren ab der Einhebung verwendet (`WGG.Entgelt.evbRueckerstattungFaellig`, auch die Grundstufe, RS0133453).
    `verwendetAm`: der Tag der Verwendung, `none`: nicht verwendet. Für später eingehobene oder bis 30. Juni 2016 verbrauchte sagt
    der Satz nichts (`none`).

    @key p39/abs33/satz2 -/
def rueckerstattung33 (einhebung : Datum) (verwendetAm : Option Datum) (heuteJahr : Nat) (wieDezember1993 : Bool) : Option Bool :=
  if Datum.le einhebung ⟨2016, 6, 30⟩ && !verwendetAm.any (fun v => Datum.le v ⟨2016, 6, 30⟩) then
    some (WGG.Entgelt.evbRueckerstattungFaellig einhebung.jahr heuteJahr
      (verwendetAm.any (fun v => decide (v.jahr < einhebung.jahr + 20))) wieDezember1993)
  else none

/-! ## Abs 35: Umstellung der Rücklage für Kostendeckung -/

/-- Abs 35 Satz 1: § 10 Abs 1 und 6 gelten für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen.

    @key p39/abs35/satz1 -/
def par10NeuAnwendbar35 (geschaeftsjahrBeginn : Datum) : Massgabe :=
  if Datum.lt ⟨2015, 12, 31⟩ geschaeftsjahrBeginn then .neu else .nichtGeregelt

/-- Die Buchungen nach Abs 35 Satz 2 bis 4 in Cent. -/
structure Umstellung35 where
  /-- Die zweckgebundene Rücklage für Kostendeckung am Ende des Geschäftsjahres. -/
  zweckgebundeneRuecklageCent : Nat
  /-- Die freien Rücklagen nach der Verrechnung (negativ: nicht gedeckt). -/
  freieRuecklagenCent : Int
  deriving DecidableEq, Repr

/-- Abs 35 Satz 2 bis 4: Saldo nach § 10 Abs 6 (Vorzeichen) zusammen mit der Bewertungsreserve: positiv in die zweckgebundene
    Rücklage, negativ gegen die freien Rücklagen; die Fehlbeträge des Vorjahres zu Beginn des folgenden Geschäftsjahres ebenfalls
    gegen die freien Rücklagen.

    @key p39/abs35/satz2 p39/abs35/satz3 p39/abs35/satz4 -/
def umstellung35 (saldoCent : Int) (bewertungsreserveCent fehlbetraegeCent : Nat) (freieRuecklagenCent : Int) : Umstellung35 :=
  let netto := saldoCent + bewertungsreserveCent
  ⟨netto.toNat, freieRuecklagenCent - (-netto).toNat - fehlbetraegeCent⟩

/-! ## Abs 36 Satz 2 und 3 -/

/-- Abs 36 Satz 2: Ist § 10a Abs 1 lit d idF 2019 ausnahmsweise nicht anzuwenden? Mehr als drei Objekte in einer noch nicht
    fertiggestellten Baulichkeit, bestehende schriftliche Vorverträge oder pönalisierte Kaufanbote beim Inkrafttreten, Anzeige
    binnen drei Monaten und Baubeginn bis 31. Dezember 2020. Die drei Monate enden rechnerisch am 1. November 2019 (Feiertag,
    Freitag): bis 31. Oktober ja, 1. bis 4. November offen (Zählung und Verschiebung nach § 903 Satz 3 ABGB als Lesart), danach
    nein. Der Baubeginn ist keine Erklärung und rückt nicht.

    @key p39/abs36/satz2 -/
def ausnahme10aGreift36 (objekte : Nat) (fertiggestellt vorvertraegeBeiInkrafttreten : Bool) (angezeigt baubeginn : Option Datum) :
    Wertung :=
  if decide (3 < objekte) && !fertiggestellt && vorvertraegeBeiInkrafttreten then
    Wertung.und
      (match angezeigt with
        | none => .nein
        | some a => fristBis ⟨2019, 11, 1⟩ ⟨2019, 11, 1⟩ a)
      (match baubeginn with
        | none => .offen
        | some b => Wertung.ofBool (Datum.le b ⟨2020, 12, 31⟩))
  else .nein

/-- Abs 36 Satz 3: § 14 Abs 2 und § 14d Abs 5 idF 2019 in Verfahren: ab dem 1. August 2019 anhängig gemachte jedenfalls. Für
    früher eingebrachte, an diesem Tag noch offene lässt der Wortlaut beides zu (offen); vorher erledigte erfasst er nicht.

    @key p39/abs36/satz3 -/
def verfahren36 (anhaengigGemacht : Datum) (erledigt : Option Datum) : Massgabe :=
  if Datum.le inkrafttreten2019 anhaengigGemacht then .neu
  else WGG.AnwendungSchlussbestimmung.wennAnhaengig (anhaengigAm anhaengigGemacht erledigt inkrafttreten2019) .offen

/-! ## Abs 39 und 40: Valorisierungen -/

/-- Abs 39 und 40: Gelten die neuen Valorisierungsregeln (§§ 13 Abs 6, 14 Abs 7a, 14d Abs 2, 39 Abs 18 Z 2) für die
    Valorisierung am Tag? Sie gelten für Valorisierungen nach dem Inkrafttreten, ungeachtet der Verträge; das Inkrafttreten
    ist der Tag nach der Kundmachung (Art 4 Abs 1w und 1x). Ohne Kundmachungstag offen.

    @key p39/abs39 p39/abs40 -/
def valorisierung3940 (kundmachung : Option Datum) (valorisierung : Datum) : Massgabe :=
  match kundmachung with
  | none => .offen
  | some k => if Datum.lt k valorisierung then .neu else .nichtGeregelt

/-! ## Sätze -/

/-- Abs 21: Grenztag. -/
theorem abs21_faelle :
    paragrafen15Gelten21 ⟨2001, 12, 31⟩ = .nichtGeregelt ∧ paragrafen15Gelten21 ⟨2002, 1, 1⟩ = .neu := by decide

/-- Abs 21b und 21c: Grenztage; der 30. Juni 2002 ist ein Sonntag. -/
theorem abs21bc_grenzen :
    preisregel21b (some ⟨2002, 6, 30⟩) = .bisherig ∧ preisregel21b (some ⟨2002, 7, 1⟩) = .offen ∧
    preisregel21b (some ⟨2002, 7, 2⟩) = .nichtGeregelt ∧
    preisregel21b none = .nichtGeregelt ∧ par7Abs3Z6aAlt21c ⟨2002, 6, 30⟩ = .ja ∧ par7Abs3Z6aAlt21c ⟨2002, 7, 1⟩ = .offen := by
  decide +kernel

/-- Abs 23 und 36 Satz 1: ein Geschäftsjahr, das am 1. Jänner beginnt, hat die jeweils neuere Fassung. -/
theorem fassung7Abs7_tage :
    fassung7Abs7 ⟨1997, 12, 31⟩ = .nichtGeregelt ∧ fassung7Abs7 ⟨1998, 1, 1⟩ = .idF1999 ∧
    fassung7Abs7 ⟨2018, 12, 31⟩ = .idF1999 ∧ fassung7Abs7 ⟨2019, 1, 1⟩ = .idF2019 := by decide

/-- Abs 27: Bezug am 30. Juni 2000, Auflösung 2000 (alter Betrag), 2001 (noch ohne Abschreibung), 2002 (1 vH), 2026 (25 vH). Bei
    Bezug am 1. Juli 2000, unbekanntem Bezug und bei Bewilligung vor 1955 rechnet die Regel nicht. -/
theorem rueckzahlung27_grenzen :
    rueckzahlung27 1990 (some ⟨2000, 6, 30⟩) ⟨2000, 12, 31⟩ 100000 = some 100000 ∧
    rueckzahlung27 1990 (some ⟨2000, 6, 30⟩) ⟨2001, 12, 31⟩ 100000 = some 100000 ∧
    rueckzahlung27 1990 (some ⟨2000, 6, 30⟩) ⟨2002, 1, 1⟩ 100000 = some 99000 ∧
    rueckzahlung27 1978 (some ⟨1980, 1, 1⟩) ⟨2026, 6, 1⟩ 100000 = some 75000 ∧
    rueckzahlung27 1990 (some ⟨2000, 7, 1⟩) ⟨2026, 6, 1⟩ 100000 = none ∧
    rueckzahlung27 1990 none ⟨2026, 6, 1⟩ 100000 = none ∧
    rueckzahlung27 1954 (some ⟨1954, 6, 1⟩) ⟨2026, 6, 1⟩ 100000 = none := by decide +kernel

/-- Abs 31 lit a: nur für vor 2007 begründetes Wohnungseigentum und ab 1. Jänner 2007. -/
theorem anwendbar31_grenzen :
    anwendbar31 ⟨2006, 12, 31⟩ ⟨2007, 1, 1⟩ = .neu ∧ anwendbar31 ⟨2006, 12, 31⟩ ⟨2006, 12, 31⟩ = .nichtGeregelt ∧
    anwendbar31 ⟨2007, 1, 1⟩ ⟨2008, 1, 1⟩ = .nichtGeregelt := by decide

/-- Abs 31 lit a: die Schlussabrechnung bis 30. Juni 2007 (Samstag). -/
theorem schlussabrechnung31_frist :
    schlussabrechnungRechtzeitig31 ⟨2006, 12, 31⟩ ⟨2007, 6, 30⟩ = some .ja ∧
    schlussabrechnungRechtzeitig31 ⟨2006, 12, 31⟩ ⟨2007, 7, 1⟩ = some .offen ∧
    schlussabrechnungRechtzeitig31 ⟨2006, 12, 31⟩ ⟨2007, 7, 2⟩ = some .offen ∧
    schlussabrechnungRechtzeitig31 ⟨2006, 12, 31⟩ ⟨2007, 7, 3⟩ = some .nein ∧
    schlussabrechnungRechtzeitig31 ⟨2007, 1, 1⟩ ⟨2007, 6, 1⟩ = none := by decide +kernel

/-- Abs 31 lit b: Der Rücklagenbeitrag mindert den Rest. -/
theorem abrechnung31_lit_b :
    restNachSchlussabrechnung31 ⟨2006, 1, 1⟩ 1000 300 200 = some 500 ∧
    restNachSchlussabrechnung31 ⟨2006, 1, 1⟩ 1000 900 200 = some 0 ∧
    restNachSchlussabrechnung31 ⟨2007, 1, 1⟩ 1000 300 200 = none ∧
    restNachSchlussabrechnung31 ⟨2006, 12, 31⟩ 1000 300 200 = some 500 := by decide

/-- Abs 32 und 33: Die Grenztage der alten Regeln und der Weiterverrechnung. -/
theorem abs32_33_grenzen :
    alteWertsicherungAnwendbar32 ⟨2015, 12, 31⟩ = .offen ∧ alteWertsicherungAnwendbar32 ⟨2016, 1, 1⟩ = .nein ∧
    betraege2016Weiter33 true ⟨2016, 6, 30⟩ = .offen ∧ betraege2016Weiter33 true ⟨2016, 7, 1⟩ = .ja ∧
    betraege2016Weiter33 true ⟨2018, 12, 31⟩ = .ja ∧ betraege2016Weiter33 true ⟨2019, 1, 1⟩ = .nein ∧
    betraege2016Weiter33 false ⟨2017, 1, 1⟩ = .offen ∧ betraege2016Weiter33 false ⟨2019, 1, 1⟩ = .nein := by decide

/-- Abs 33 Satz 2: nur bis 30. Juni 2016 eingehoben und nicht bis dahin verwendet; nach 20 Kalenderjahren zurückzuerstatten, wenn
    die Verwendung ausblieb oder zu spät kam. -/
theorem abs33_rueckerstattung :
    rueckerstattung33 ⟨2005, 5, 1⟩ none 2025 false = some true ∧ rueckerstattung33 ⟨2005, 5, 1⟩ none 2024 false = some false ∧
    rueckerstattung33 ⟨2005, 5, 1⟩ (some ⟨2016, 6, 30⟩) 2025 false = none ∧
    rueckerstattung33 ⟨2005, 5, 1⟩ (some ⟨2016, 7, 1⟩) 2025 false = some false ∧
    rueckerstattung33 ⟨2005, 5, 1⟩ (some ⟨2024, 12, 31⟩) 2030 false = some false ∧
    rueckerstattung33 ⟨2005, 5, 1⟩ (some ⟨2025, 1, 1⟩) 2030 false = some true ∧
    rueckerstattung33 ⟨2016, 7, 1⟩ none 2040 false = none ∧ rueckerstattung33 ⟨2016, 6, 30⟩ none 2040 false = some true := by
  decide +kernel

/-- Abs 35: positiver Saldo in die Rücklage, Bewertungsreserve dazu, negativer Rest gegen die freien Rücklagen, Fehlbeträge ebenso. -/
theorem abs35_umstellung :
    umstellung35 500 100 0 1000 = ⟨600, 1000⟩ ∧ umstellung35 (-300) 100 0 1000 = ⟨0, 800⟩ ∧
    umstellung35 (-50) 100 0 1000 = ⟨50, 1000⟩ ∧ umstellung35 0 0 200 1000 = ⟨0, 800⟩ ∧
    umstellung35 (-2000) 0 0 1000 = ⟨0, -1000⟩ ∧ par10NeuAnwendbar35 ⟨2015, 12, 31⟩ = .nichtGeregelt ∧
    par10NeuAnwendbar35 ⟨2016, 1, 1⟩ = .neu := by decide

/-- Abs 36 Satz 2: jede Voraussetzung ist nötig; Grenzzahl, Grenztage. -/
theorem abs36_ausnahme10a :
    ausnahme10aGreift36 4 false true (some ⟨2019, 10, 31⟩) (some ⟨2020, 12, 31⟩) = .ja ∧
    ausnahme10aGreift36 3 false true (some ⟨2019, 9, 1⟩) (some ⟨2020, 1, 1⟩) = .nein ∧
    ausnahme10aGreift36 4 true true (some ⟨2019, 9, 1⟩) (some ⟨2020, 1, 1⟩) = .nein ∧
    ausnahme10aGreift36 4 false false (some ⟨2019, 9, 1⟩) (some ⟨2020, 1, 1⟩) = .nein ∧
    ausnahme10aGreift36 4 false true none (some ⟨2020, 1, 1⟩) = .nein ∧
    ausnahme10aGreift36 4 false true (some ⟨2019, 11, 1⟩) (some ⟨2020, 1, 1⟩) = .offen ∧
    ausnahme10aGreift36 4 false true (some ⟨2019, 11, 4⟩) (some ⟨2020, 1, 1⟩) = .offen ∧
    ausnahme10aGreift36 4 false true (some ⟨2019, 11, 5⟩) (some ⟨2020, 1, 1⟩) = .nein ∧
    ausnahme10aGreift36 4 false true (some ⟨2019, 9, 1⟩) (some ⟨2021, 1, 1⟩) = .nein ∧
    ausnahme10aGreift36 4 false true (some ⟨2019, 9, 1⟩) none = .offen := by decide +kernel

/-- Abs 36 Satz 3: vor, an und nach dem 1. August 2019 anhängige Verfahren. -/
theorem abs36_verfahren :
    verfahren36 ⟨2019, 8, 1⟩ none = .neu ∧ verfahren36 ⟨2018, 1, 1⟩ none = .offen ∧
    verfahren36 ⟨2018, 1, 1⟩ (some ⟨2019, 7, 31⟩) = .nichtGeregelt ∧
    verfahren36 ⟨2018, 1, 1⟩ (some ⟨2019, 8, 1⟩) = .offen ∧ verfahren36 ⟨2019, 8, 1⟩ (some ⟨2019, 8, 1⟩) = .neu := by decide +kernel

/-- Abs 39 und 40: Nur Valorisierungen nach der Kundmachung. -/
theorem valorisierung3940_faelle :
    valorisierung3940 (some ⟨2024, 1, 1⟩) ⟨2024, 4, 1⟩ = .neu ∧ valorisierung3940 (some ⟨2024, 4, 1⟩) ⟨2024, 4, 1⟩ = .nichtGeregelt ∧
    valorisierung3940 none ⟨2026, 4, 1⟩ = .offen := by decide

end AustrianLawLean.WGG.UebergangStichtage
