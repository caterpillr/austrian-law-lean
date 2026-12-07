import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AlVG.Arbeitslosengeld
import AustrianLawLean.AVRAG.Weiterbildung

/-!
# Weiterbildungsgeld und Bildungsteilzeitgeld (§§ 26, 26a AlVG, außer Kraft seit 1. April 2025)

Fassung: RIS, Arbeitslosenversicherungsgesetz 1977 (Gesetzesnummer 10008407). Die §§ 26 und 26a sind
„mit Ablauf des 31.3.2025 außer Kraft getreten“ (so das Inhaltsverzeichnis im RIS). Zitiert wird die
letzte Fassung, **Fassung vom 31. März 2025** (Abfrage mit `--datum 2025-03-31`): § 26
(`NOR40182408`), § 26a (`NOR40190607`). Für Zeiträume danach gilt das Übergangsrecht in § 80 Abs 19
(`NOR40280227`) und § 81 Abs 19 (`NOR40269865`), geltende Fassung am 5. Dezember 2026. Eine Abfrage
beider Paragraphen mit `--datum 2025-04-01`, `2025-12-31` und `2027-06-01` ergibt „Nichts gefunden“.
Die Bestimmung des § 80 Abs 19 AlVG steht erstmals in der Fassung `NOR40268880` (ab 19. März 2025,
Kundmachungsstand BGBl. I Nr. 7/2025; die Fassung davor, bis 18. März 2025, `NOR40255760`, hat
keinen Abs 19). Am 7. Dezember 2026 meldet `ris.py stand` die §§ 26 und 26a als „gelten heute nicht mehr“:
Das ist dieser Stand, das Modell bildet ihn ab (`rechtslage`, `rechtslage_nach_aufhebung`, Test in
`Aenderungen`); eine Änderung war für AP 106 nicht nötig.
Die heutige Förderung ist die Weiterbildungsbeihilfe nach § 37e AMSG (politisch „Weiterbildungszeit“), siehe `AMSG.Weiterbildungsbeihilfe`.

Zitate:
* **§ 80 Abs 19 AlVG:** „Die §§ 26 und 26a jeweils samt Überschrift treten mit Ablauf des 31. März
  2025 außer Kraft.“
* **§ 81 Abs 19 AlVG:** „§ 26 und § 26a gelten für Personen, deren Bezug von Weiterbildungsgeld oder
  von Bildungsteilzeitgeld spätestens am 31. März 2025 begonnen hat, für die verbleibende, zuerkannte
  Bezugsdauer weiter. Diese gelten auch für Personen, die die Bildungskarenz oder Bildungsteilzeit
  nachweislich spätestens am 28. Februar 2025 vereinbart haben und die Bildungsmaßnahme spätestens am
  31. Mai 2025 beginnt.“
* **§ 26 Abs 1 Einleitung AlVG (31. 3. 2025):** „Personen, die eine Bildungskarenz gemäß § 11 oder
  eine Freistellung gegen Entfall des Arbeitsentgeltes gemäß § 12 AVRAG in Anspruch nehmen und die
  Anwartschaft auf Arbeitslosengeld erfüllen, gebührt für die vereinbarte Dauer ein Weiterbildungsgeld
  in der Höhe des Arbeitslosengeldes, mindestens jedoch in der Höhe von 14,53 Euro täglich, bei
  Erfüllung der nachstehenden Voraussetzungen:“
* **§ 26 Abs 1 Z 1 Satz 1 und 2 AlVG:** „Bei einer Bildungskarenz gemäß § 11 AVRAG muss die Teilnahme
  an einer im Wesentlichen der Dauer der Bildungskarenz entsprechenden Weiterbildungsmaßnahme
  nachgewiesen werden. Das Ausmaß der Weiterbildungsmaßnahme muss mindestens 20 Wochenstunden, bei
  Personen mit Betreuungsverpflichtungen für Kinder bis zum vollendeten siebenten Lebensjahr, für die
  keine längere Betreuungsmöglichkeit besteht, mindestens 16 Wochenstunden betragen.“
* **§ 26 Abs 1 Z 3 Satz 1 bis 4 AlVG:** „Innerhalb einer Rahmenfrist von vier Jahren kann,
  unabhängig davon ob eine Bildungskarenz oder eine Freistellung gegen Entfall des Arbeitsentgelts
  vorliegt, insgesamt längstens ein Jahr Weiterbildungsgeld bezogen werden. Wenn die
  Weiterbildungsmaßnahme in Teilen stattfindet, kann das Weiterbildungsgeld innerhalb einer
  Rahmenfrist von vier Jahren fortbezogen werden. Wurde innerhalb der Rahmenfrist bereits
  Bildungsteilzeitgeld (§ 26a) bezogen, so ist der Zeitraum, in dem Bildungsteilzeitgeld bezogen wurde,
  zur Hälfte auf die Bezugsdauer für Weiterbildungsgeld anzurechnen. Bruchteile von Tagen bleiben
  außer Betracht.“
* **§ 26 Abs 1 Z 4 Satz 1 AlVG:** „Vor Inanspruchnahme der Bildungskarenz muss die karenzierte Person
  aus dem nunmehr karenzierten Arbeitsverhältnis ununterbrochen sechs Monate
  arbeitslosenversicherungspflichtig beschäftigt gewesen sein; bei einem befristeten
  Arbeitsverhältnis in einem Saisonbetrieb muss sie ununterbrochen drei Monate
  arbeitslosenversicherungspflichtig beschäftigt gewesen sein.“
* **§ 26 Abs 1 Z 5 Satz 1 AlVG (Studium):** „Erfolgt die Weiterbildung in Form eines Studiums an einer
  im § 3 des Studienförderungsgesetzes 1992 (StudFG), BGBl. Nr. 305/1992, genannten Einrichtung, so
  ist nach jeweils sechs Monaten (nach jedem Semester) ein Nachweis über die Ablegung von Prüfungen aus
  Pflicht- und Wahlfächern im Gesamtumfang von vier Semesterwochenstunden oder im Ausmaß von acht
  ECTS-Punkten oder ein anderer geeigneter Erfolgsnachweis […] zu erbringen.“
* **§ 26 Abs 3 AlVG:** „Bei Vorliegen einer Beschäftigung oder einer selbständigen Erwerbstätigkeit
  gebührt kein Weiterbildungsgeld, es sei denn, daß § 12 Abs. 6 lit. a, b, c, d, e oder g
  (Geringfügigkeit) zutrifft. Wer auf Grund einer Ausbildung oder mehrerer Ausbildungen Einkünfte
  erzielt, deren Höhe das Eineinhalbfache der Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG übersteigt,
  hat keinen Anspruch auf Weiterbildungsgeld.“
* **§ 26a Abs 1 Einleitung AlVG (31. 3. 2025):** „Personen, die eine Bildungsteilzeit gemäß § 11a
  AVRAG in Anspruch nehmen und die Anwartschaft auf Arbeitslosengeld erfüllen, gebührt für die
  vereinbarte Dauer ein Bildungsteilzeitgeld bei Erfüllung der nachstehenden Voraussetzungen:“
* **§ 26a Abs 1 Z 1 Satz 1 und 2 AlVG:** „Die Teilnahme an einer im Wesentlichen der Dauer der
  Bildungsteilzeit entsprechenden Weiterbildungsmaßnahme ist nachzuweisen. Das Ausmaß der
  Weiterbildungsmaßnahme muss mindestens zehn Wochenstunden betragen.“
* **§ 26a Abs 1 Z 2 Satz 1 und 3 AlVG:** „Innerhalb einer Rahmenfrist von vier Jahren kann insgesamt
  längstens zwei Jahre Bildungsteilzeitgeld bezogen werden.“ und „Wurde innerhalb der Rahmenfrist
  bereits Weiterbildungsgeld bezogen, so ist der Zeitraum, in dem Weiterbildungsgeld bezogen wurde,
  doppelt auf die Bezugsdauer für Bildungsteilzeitgeld anzurechnen.“
* **§ 26a Abs 1 Z 3 Satz 1 und 2 AlVG:** „Vor der Herabsetzung der Arbeitszeit muss die jeweilige
  wöchentliche Normalarbeitszeit ununterbrochen sechs Monate, bei einem befristeten Arbeitsverhältnis
  in einem Saisonbetrieb ununterbrochen drei Monate lang gleich hoch gewesen sein. Das aus dem
  Arbeitsverhältnis erzielte Entgelt muss in dieser Zeit sowie während der Bildungsteilzeit über der
  Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG liegen.“
* **§ 26a Abs 1 Z 5 Satz 2 AlVG:** „Ein Anspruch auf Bildungsteilzeitgeld für Zeiträume, in denen sich
  a) in Betrieben bis einschließlich 50 arbeitslosenversicherungspflichtig beschäftigten
  Arbeitnehmer/innen vier Arbeitnehmer/innen und b) in Betrieben mit über 50
  arbeitslosenversicherungspflichtig beschäftigten Arbeitnehmer/innen mehr als 8 vH der Belegschaft
  bereits in Bildungsteilzeit befinden und Bildungsteilzeitgeld beziehen, besteht nur, wenn der
  Regionalbeirat des Arbeitsmarktservice durch mehrheitlichen Beschluss dem Überschreiten dieser
  Schwellenwerte zustimmt.“
* **§ 26a Abs 2 Satz 1 bis 3 AlVG:** „Das Bildungsteilzeitgeld beträgt für jede volle Arbeitsstunde,
  um die die wöchentliche Normalarbeitszeit verringert wird, 0,76 € täglich. Bruchteile einer
  Arbeitsstunde werden nicht abgegolten. Das Bildungsteilzeitgeld ist jährlich, erstmals für das Jahr
  2015, mit dem Anpassungsfaktor gemäß § 108f ASVG zu vervielfachen und kaufmännisch auf einen Cent zu
  runden.“
* **§ 26a Abs 3 Satz 1 AlVG:** „Bei Vorliegen einer anderen Beschäftigung oder einer selbständigen
  Erwerbstätigkeit gebührt kein Bildungsteilzeitgeld, es sei denn, dass § 12 Abs. 6 lit. a, b, c, d, e
  oder g (Geringfügigkeit) zutrifft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "AVRAG §11" --gericht Vwgh --text` (zehn Treffer gesehen; die
Entscheidungen betreffen § 26 AlVG in der damaligen Fassung). Im Wortlaut:
* **VwGH 6. 9. 2023, Ra 2022/08/0010** (ECLI:AT:VWGH:2023:RA2022080010.L03): „Gehen die Parteien des
  Arbeitsvertrages von ihrer nach § 11 AVRAG 1993 abgeschlossenen Vereinbarung ab und wird somit in
  der Folge eine Bildungskarenz im Sinn des § 26 Abs. 1 AlVG 1977 nicht mehr in Anspruch genommen, fällt
  eine Voraussetzung des Anspruches auf Weiterbildungsgeld weg und ist die Leistung daher ab diesem
  Zeitpunkt nach § 24 Abs. 1 AlVG 1977 einzustellen.“ (Nicht modelliert, nur genannt.)
* **VwGH 13. 6. 2023, Ra 2021/08/0032** (ECLI:AT:VWGH:2023:RA2021080032.L02): keine „teleologische
  Reduktion“ des § 26 Abs 2 AlVG für Saisonbetriebe (Zeiten, die für die Anwartschaft auf
  Arbeitslosengeld herangezogen wurden, können für das Weiterbildungsgeld nicht nochmals berücksichtigt
  werden). Das Modell setzt die Anwartschaft als Eingabe (`anwartschaft`) und rechnet die
  Doppelverwertung nicht.
Alles darüber hinaus (insbesondere die Anwendung auf das Übergangsrecht) ist **Anwendung**, keine
Rechtsprechung.

## Befunde

* **Ab 1. April 2025 kein Weiterbildungsgeld mehr, außer nach Übergangsrecht
  (`rechtslage_nach_aufhebung`):** Für einen Zeitraum nach dem 31. März 2025 gilt das alte Recht nur,
  wenn der Bezug spätestens am 31. März 2025 begann oder die Bildungskarenz bzw. Bildungsteilzeit
  spätestens am 28. Februar 2025 vereinbart wurde und die Maßnahme spätestens am 31. Mai 2025 begann
  (`uebergang_beispiele`). Sonst ist die Rechtslage `nurBeihilfe` (kein Geld nach §§ 26, 26a, aber Weiterbildungsbeihilfe nach § 37e AMSG als Kann-Leistung möglich), und zwar auch für eine nach § 11 oder
  § 11a AVRAG zulässige Vereinbarung (siehe Fall 2.13).
* **Karenz und Teilzeit zählen gegeneinander (`anrechnung_konsistent`):** Ein Tag Weiterbildungsgeld
  verbraucht zwei Tage Bildungsteilzeitgeld, ein Tag Bildungsteilzeitgeld einen halben Tag
  Weiterbildungsgeld. Wer 120 Tage Weiterbildungsgeld hatte, hat für die Rahmenfrist noch 490 Tage
  Bildungsteilzeitgeld offen (`rest_beispiel`).
* **Mindestens 14,53 Euro (`wbg_mindestens`):** Das Weiterbildungsgeld war nie niedriger als der
  Mindestbetrag und nie niedriger als das Arbeitslosengeld.
* **Bildungsteilzeitgeld wächst mit den Stunden (`btz_monoton`):** Für jede volle Stunde Reduktion
  gab es den Satz, Bruchteile nichts (`btz_bruchteile`).

**Annahmen:** (1) Zeiträume in Tagen, ein Jahr sind 365 Tage, zwei Jahre 730 Tage (das Gesetz sagt
„ein Jahr“ und „zwei Jahre“; die Tageszählung ist Annahme). (2) Datumsangaben als `Grundlagen.Datum` (früher als Zahl `JJJJMMTT`).
(3) Bildungsteilzeitgeld je Stunde und Tag in Cent ist ein Parameter, der um den jährlichen
Anpassungsfaktor (§ 108f ASVG) aufgewertet ist; der Gesetzesbetrag 0,76 Euro (76 Cent) ist nur der
Grundbetrag, die Aufwertung für 2025 ist nicht aus dem RIS belegt und wird nicht hochgerechnet.
(4) Die Schwelle „vier“ in § 26a Abs 1 Z 5 lit a wird als „mindestens vier andere Arbeitnehmer bereits
in Bildungsteilzeit“ gelesen, bei lit b als „mehr als 8 vH der Belegschaft“ nach Kreuzmultiplikation;
ob die antragstellende Person mitzählt, sagt der Wortlaut nicht (**Lesart**). (5) Die Anwartschaft
nach § 14 AlVG kommt aus `AlVG.Arbeitslosengeld.anwartschaft`; der Aufrufer übergibt die Wochen.
(6) Studiumsnachweis: das Gesetz lässt „ein anderer geeigneter Erfolgsnachweis“ gelten; das Modell
prüft nur die genannten Prüfungsumfänge, nicht den anderen Nachweis.

## Nicht modelliert

* Die Weiterbildungsbeihilfe nach § 37e AMSG (eigenes Modul).
* Dass § 81 Abs 19 Satz 1 nur „für die verbleibende, zuerkannte Bezugsdauer“ gilt: `rechtslage` sagt nur,
  ob die §§ 26, 26a anwendbar sind, nicht, wie lange der Bezug noch läuft (dafür `wbgRest`, `btzRest`).
* Die Freistellung gegen Entfall des Arbeitsentgeltes nach § 12 AVRAG samt Ersatzarbeitskraft
  (§ 26 Abs 1 Z 2), die Voraussetzungen der Praxisausbildung (Z 1 Satz 4), die Nachsicht bei
  Anspruchsverlust (Z 5 Satz 5), § 26 Abs 2 (Doppelverwertung von Zeiten), Abs 4 bis 8 (Lösung des
  Dienstverhältnisses, gleichartige Regelungen, Arbeitsunfähigkeit, Anwendung der §§ 16 ff, Steuer),
  § 26a Abs 4 (Lösung des Dienstverhältnisses und Wechsel zum Weiterbildungsgeld), Abs 5 und 6,
  Verfahren (Antrag, Arbeitgebererklärung nach § 26a Abs 1 Z 6).
* Die Höhe des Arbeitslosengeldes (siehe `AlVG.Arbeitslosengeld.tagessatz`; das Weiterbildungsgeld
  war „in der Höhe des Arbeitslosengeldes“ und wird hier als Eingabe übergeben).
* Die Anpassung des Mindestbetrags von 14,53 Euro: im Gesetzestext der Fassung vom 31. März 2025 steht
  dieser Betrag; ob er je valorisiert wurde, ist nicht abgefragt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AlVG.Weiterbildungsgeld

open AlVG.Arbeitslosengeld

/-- Kalendertag: der gemeinsame Datumstyp `Grundlagen.Datum`; verglichen wird mit `Grundlagen.Datum.le` und `Grundlagen.Datum.lt`. -/
abbrev Datum := Grundlagen.Datum

/-- § 80 Abs 19 AlVG: Letzter Tag, an dem die §§ 26 und 26a galten: 31. März 2025. -/
def letzterGeltungstag : Datum := ⟨2025, 3, 31⟩

/-- § 81 Abs 19 Satz 2 AlVG: Spätester Tag der Vereinbarung: 28. Februar 2025. -/
def spaetesteVereinbarung : Datum := ⟨2025, 2, 28⟩

/-- § 81 Abs 19 Satz 2 AlVG: Spätester Beginn der Bildungsmaßnahme: 31. Mai 2025. -/
def spaetesterMassnahmenbeginn : Datum := ⟨2025, 5, 31⟩

/-- Angaben für das Übergangsrecht nach § 81 Abs 19 AlVG. -/
structure Uebergang where
  /-- Beginn des Bezugs von Weiterbildungsgeld oder Bildungsteilzeitgeld (Satz 1), falls ein Bezug
      begonnen hat. -/
  bezugBegonnen : Option Datum := none
  /-- Tag, an dem die Bildungskarenz oder Bildungsteilzeit „nachweislich“ vereinbart wurde (Satz 2). -/
  vereinbart : Option Datum := none
  /-- Beginn der Bildungsmaßnahme (Satz 2). -/
  massnahmeBeginn : Option Datum := none
  deriving DecidableEq, Repr

/-- § 81 Abs 19 AlVG: Das Übergangsrecht greift, wenn der Bezug spätestens am 31. März 2025 begann
    (Satz 1) oder die Vereinbarung spätestens am 28. Februar 2025 geschlossen wurde und die
    Maßnahme spätestens am 31. Mai 2025 beginnt (Satz 2). -/
def uebergangErfuellt (u : Uebergang) : Bool :=
  (match u.bezugBegonnen with
   | some d => Grundlagen.Datum.le d letzterGeltungstag
   | none => false) ||
  (match u.vereinbart, u.massnahmeBeginn with
   | some v, some m => Grundlagen.Datum.le v spaetesteVereinbarung && Grundlagen.Datum.le m spaetesterMassnahmenbeginn
   | _, _ => false)

/-- Welche Rechtslage für einen Bezugszeitraum gilt. -/
inductive Rechtslage where
  /-- Zeitraum bis 31. März 2025: §§ 26, 26a in der letzten Fassung (§ 80 Abs 19). -/
  | altesRecht
  /-- Zeitraum danach, aber Übergangsrecht nach § 81 Abs 19 greift. -/
  | uebergangsrecht
  /-- Zeitraum danach ohne Übergangsrecht: §§ 26, 26a sind außer Kraft, es gibt keinen Anspruch auf
      Weiterbildungs- oder Bildungsteilzeitgeld. Möglich bleibt die Weiterbildungsbeihilfe als
      Kann-Leistung nach § 37e AMSG (`AMSG.Weiterbildungsbeihilfe`). -/
  | nurBeihilfe
  deriving DecidableEq, Repr

/-- § 80 Abs 19 und § 81 Abs 19 AlVG: Rechtslage für einen Zeitraum, der am Tag `zeitraum` liegt.
    Bis einschließlich 31. März 2025 gelten die §§ 26, 26a; später nur nach Übergangsrecht. -/
def rechtslage (zeitraum : Datum) (u : Uebergang) : Rechtslage :=
  if Grundlagen.Datum.le zeitraum letzterGeltungstag then .altesRecht
  else if uebergangErfuellt u then .uebergangsrecht
  else .nurBeihilfe

/-- Ob die §§ 26, 26a für den Zeitraum anwendbar sind. -/
def anwendbar (r : Rechtslage) : Bool := decide (r ≠ .nurBeihilfe)

/-- Warum ein Anspruch nicht besteht. Jeder Grund hat einen eigenen Konstruktor. -/
inductive Grund where
  /-- Die §§ 26, 26a gelten für diesen Zeitraum nicht mehr (§ 80 Abs 19). -/
  | aufgehoben
  /-- Anwartschaft auf Arbeitslosengeld nicht erfüllt (§ 26 Abs 1, § 26a Abs 1 Einleitung). -/
  | keineAnwartschaft
  /-- Die Weiterbildungsmaßnahme hat zu wenige Wochenstunden und es fehlt der Nachweis der
      zusätzlichen Lernzeiten (§ 26 Abs 1 Z 1, § 26a Abs 1 Z 1). -/
  | massnahmeZuGering
  /-- Nicht lange genug beschäftigt oder Normalarbeitszeit nicht lange gleich hoch (§ 26 Abs 1 Z 4,
      § 26a Abs 1 Z 3). -/
  | vorbeschaeftigungZuKurz
  /-- Es liegt eine nicht geringfügige Beschäftigung oder Erwerbstätigkeit vor (§ 26 Abs 3,
      § 26a Abs 3). -/
  | schaedlicheBeschaeftigung
  /-- Einkünfte aus der Ausbildung über dem Eineinhalbfachen der Geringfügigkeitsgrenze (§ 26 Abs 3
      Satz 2, § 26a Abs 3 Satz 2). -/
  | ausbildungseinkuenfteZuHoch
  /-- Das Entgelt aus dem Arbeitsverhältnis liegt nicht über der Geringfügigkeitsgrenze
      (§ 26a Abs 1 Z 3 Satz 2). -/
  | entgeltNichtUeberGrenze
  /-- Betriebsgrenze überschritten und keine Zustimmung des Regionalbeirats (§ 26a Abs 1 Z 5). -/
  | betriebsgrenzeOhneZustimmung
  /-- Die Rahmenfrist ist ausgeschöpft (§ 26 Abs 1 Z 3, § 26a Abs 1 Z 2). -/
  | bezugsdauerErschoepft
  deriving DecidableEq, Repr

/-- Ergebnis: kein Anspruch (mit Grund) oder täglicher Betrag in Cent. -/
inductive Anspruch where
  | keiner (grund : Grund)
  | gebuehrt (tagessatzCent : Nat)
  deriving DecidableEq, Repr

/-- § 26 Abs 1 Einleitung: Mindestbetrag des Weiterbildungsgeldes, 14,53 Euro täglich, in Cent. -/
def wbgMindestens : Nat := 1453

/-- § 26 Abs 1 Einleitung AlVG: Weiterbildungsgeld „in der Höhe des Arbeitslosengeldes, mindestens
    jedoch in der Höhe von 14,53 Euro täglich“. -/
def wbgTag (alg : Nat) : Nat := max alg wbgMindestens

/-- Ein Jahr Weiterbildungsgeld in Tagen (§ 26 Abs 1 Z 3 Satz 1, Annahme 365). -/
def wbgJahr : Nat := 365

/-- Zwei Jahre Bildungsteilzeitgeld in Tagen (§ 26a Abs 1 Z 2 Satz 1, Annahme 730). -/
def btzJahre : Nat := 730

/-- § 26 Abs 1 Z 3 Satz 1 und 3: Restliche Tage Weiterbildungsgeld in der Rahmenfrist; bereits
    bezogenes Bildungsteilzeitgeld zählt zur Hälfte (Bruchteile von Tagen außer Betracht). -/
def wbgRest (wbgBezogen btzBezogen : Nat) : Nat := wbgJahr - wbgBezogen - btzBezogen / 2

/-- § 26a Abs 1 Z 2 Satz 1 und 3: Restliche Tage Bildungsteilzeitgeld in der Rahmenfrist; bereits
    bezogenes Weiterbildungsgeld zählt doppelt. -/
def btzRest (wbgBezogen btzBezogen : Nat) : Nat := btzJahre - btzBezogen - 2 * wbgBezogen

/-- § 26 Abs 1 Z 1 Satz 2: Mindestumfang der Weiterbildungsmaßnahme in Wochenstunden: 20, bei
    Betreuungsverpflichtung für Kinder bis zum vollendeten siebenten Lebensjahr ohne längere
    Betreuungsmöglichkeit 16. -/
def wbgMindeststunden (betreuung : Bool) : Nat := if betreuung then 16 else 20

/-- § 26a Abs 1 Z 1 Satz 2: Mindestumfang der Weiterbildungsmaßnahme bei Bildungsteilzeit: zehn
    Wochenstunden. -/
def btzMindeststunden : Nat := 10

/-- § 26 Abs 1 Z 5: Studium: Prüfungsnachweis je Semester von acht ECTS-Punkten (alternativ vier
    Semesterwochenstunden, hier nicht eigens). -/
def wbgStudiumNachweis (ects : Nat) : Bool := decide (8 ≤ ects)

/-- § 26a Abs 1 Z 4: Studium bei Bildungsteilzeit: vier ECTS-Punkte je Semester. -/
def btzStudiumNachweis (ects : Nat) : Bool := decide (4 ≤ ects)

/-- Antrag auf Weiterbildungsgeld (Bildungskarenz nach § 11 AVRAG). -/
structure WbgAntrag where
  /-- Anwartschaft nach § 14 AlVG (`erstmalig`, Alter, Wochen), siehe `AlVG.Arbeitslosengeld`. -/
  erstmalig : Bool := true
  alter : Nat
  zeiten : Zeiten
  /-- Wochenstunden der Weiterbildungsmaßnahme. -/
  wochenstunden : Nat
  /-- Betreuungsverpflichtung für Kinder bis zum vollendeten siebenten Lebensjahr ohne längere
      Betreuungsmöglichkeit (§ 26 Abs 1 Z 1 Satz 2). -/
  betreuung : Bool := false
  /-- Zusätzliche Lern- und Übungszeiten nachgewiesen (§ 26 Abs 1 Z 1 Satz 3). -/
  zusatzLernzeit : Bool := false
  /-- Monate ununterbrochener arbeitslosenversicherungspflichtiger Beschäftigung im karenzierten
      Arbeitsverhältnis (§ 26 Abs 1 Z 4). -/
  beschaeftigtMonate : Nat
  /-- Befristetes Arbeitsverhältnis in einem Saisonbetrieb (drei statt sechs Monate). -/
  saison : Bool := false
  /-- Es liegt eine (andere) Beschäftigung oder selbständige Erwerbstätigkeit vor (Abs 3 Satz 1). -/
  andereBeschaeftigung : Bool := false
  /-- Diese ist geringfügig im Sinn des § 12 Abs 6 lit a bis e oder g AlVG (Parameter). -/
  geringfuegig : Bool := false
  /-- Einkünfte auf Grund der Ausbildung (Cent pro Monat) und Geringfügigkeitsgrenze nach § 5 Abs 2
      ASVG (Cent pro Monat), für Abs 3 Satz 2. -/
  ausbildungseinkuenfte : Nat := 0
  geringfuegigkeitsgrenze : Nat := 0
  /-- Bereits bezogene Tage Weiterbildungsgeld und Bildungsteilzeitgeld in der Rahmenfrist. -/
  wbgBezogen : Nat := 0
  btzBezogen : Nat := 0
  deriving Repr

/-- § 26 Abs 1 und 3 AlVG: Weiterbildungsgeld für einen Zeitraum. `alg` ist das Arbeitslosengeld,
    das der Person gebühren würde (Cent pro Tag, Eingabe). Prüfungsreihenfolge: Rechtslage,
    Anwartschaft, Maßnahme, Vorbeschäftigung, Beschäftigung, Ausbildungseinkünfte, Bezugsdauer. -/
def weiterbildungsgeld (r : Rechtslage) (a : WbgAntrag) (alg : Nat) : Anspruch :=
  if !anwendbar r then .keiner .aufgehoben
  else if !anwartschaft a.erstmalig a.alter a.zeiten then .keiner .keineAnwartschaft
  else if a.wochenstunden < wbgMindeststunden a.betreuung && !a.zusatzLernzeit
    then .keiner .massnahmeZuGering
  else if a.beschaeftigtMonate < (if a.saison then 3 else 6) then .keiner .vorbeschaeftigungZuKurz
  else if a.andereBeschaeftigung && !a.geringfuegig then .keiner .schaedlicheBeschaeftigung
  else if 3 * a.geringfuegigkeitsgrenze < 2 * a.ausbildungseinkuenfte
    then .keiner .ausbildungseinkuenfteZuHoch
  else if wbgRest a.wbgBezogen a.btzBezogen = 0 then .keiner .bezugsdauerErschoepft
  else .gebuehrt (wbgTag alg)

/-- Antrag auf Bildungsteilzeitgeld (Bildungsteilzeit nach § 11a AVRAG). -/
structure BtzAntrag where
  erstmalig : Bool := true
  alter : Nat
  zeiten : Zeiten
  /-- Wochenstunden der Weiterbildungsmaßnahme. -/
  wochenstunden : Nat
  /-- Zusätzliche Lern- und Übungszeiten nachgewiesen (§ 26a Abs 1 Z 1 Satz 3). -/
  zusatzLernzeit : Bool := false
  /-- Monate, in denen die Normalarbeitszeit ununterbrochen gleich hoch war (§ 26a Abs 1 Z 3). -/
  gleicheArbeitszeitMonate : Nat
  saison : Bool := false
  /-- Entgelt aus dem Arbeitsverhältnis über der Geringfügigkeitsgrenze, vorher und während der
      Bildungsteilzeit (§ 26a Abs 1 Z 3 Satz 2). -/
  entgeltUeberGrenze : Bool := true
  /-- Andere Beschäftigung oder Erwerbstätigkeit (Abs 3) und ob geringfügig. -/
  andereBeschaeftigung : Bool := false
  geringfuegig : Bool := false
  ausbildungseinkuenfte : Nat := 0
  geringfuegigkeitsgrenze : Nat := 0
  /-- Zahl der arbeitslosenversicherungspflichtig Beschäftigten im Betrieb und davon die Zahl der
      anderen in Bildungsteilzeit mit Bildungsteilzeitgeld (§ 26a Abs 1 Z 5). -/
  belegschaft : Nat
  andereInBtz : Nat := 0
  /-- Zustimmung des Regionalbeirats zum Überschreiten der Schwellenwerte. -/
  regionalbeirat : Bool := false
  /-- Reduktion der wöchentlichen Normalarbeitszeit in Zehntelstunden (Abs 2). -/
  reduktionZehntelstunden : Nat
  wbgBezogen : Nat := 0
  btzBezogen : Nat := 0
  deriving Repr

/-- § 26a Abs 1 Z 5 Satz 2: Die Schwellenwerte sind erreicht: in Betrieben bis einschließlich 50
    Beschäftigten vier (Lesart: mindestens vier) andere in Bildungsteilzeit, darüber mehr als 8 vH der
    Belegschaft. -/
def schwelleErreicht (belegschaft andere : Nat) : Bool :=
  if belegschaft ≤ 50 then decide (4 ≤ andere) else decide (8 * belegschaft < 100 * andere)

/-- § 26a Abs 2 AlVG: Bildungsteilzeitgeld je Tag in Cent: je volle Stunde Reduktion der Satz;
    Bruchteile einer Stunde werden nicht abgegolten. `satzCent` ist der (aufgewertete) Satz je Stunde
    und Tag. -/
def btzTag (reduktionZehntelstunden satzCent : Nat) : Nat :=
  (reduktionZehntelstunden / 10) * satzCent

/-- § 26a Abs 1 und 3 AlVG: Bildungsteilzeitgeld für einen Zeitraum. -/
def bildungsteilzeitgeld (r : Rechtslage) (a : BtzAntrag) (satzCent : Nat) : Anspruch :=
  if !anwendbar r then .keiner .aufgehoben
  else if !anwartschaft a.erstmalig a.alter a.zeiten then .keiner .keineAnwartschaft
  else if a.wochenstunden < btzMindeststunden && !a.zusatzLernzeit then .keiner .massnahmeZuGering
  else if a.gleicheArbeitszeitMonate < (if a.saison then 3 else 6) then .keiner .vorbeschaeftigungZuKurz
  else if !a.entgeltUeberGrenze then .keiner .entgeltNichtUeberGrenze
  else if a.andereBeschaeftigung && !a.geringfuegig then .keiner .schaedlicheBeschaeftigung
  else if 3 * a.geringfuegigkeitsgrenze < 2 * a.ausbildungseinkuenfte
    then .keiner .ausbildungseinkuenfteZuHoch
  else if schwelleErreicht a.belegschaft a.andereInBtz && !a.regionalbeirat
    then .keiner .betriebsgrenzeOhneZustimmung
  else if btzRest a.wbgBezogen a.btzBezogen = 0 then .keiner .bezugsdauerErschoepft
  else .gebuehrt (btzTag a.reduktionZehntelstunden satzCent)

/-! ## Sätze -/

/-- Nach dem 31. März 2025 gelten die §§ 26, 26a ohne Übergangsrecht nicht mehr (§ 80 Abs 19); es bleibt nur die Beihilfe nach § 37e AMSG. -/
theorem rechtslage_nach_aufhebung (zeitraum : Datum) (u : Uebergang)
    (hz : Grundlagen.Datum.lt letzterGeltungstag zeitraum = true) (hu : uebergangErfuellt u = false) :
    rechtslage zeitraum u = .nurBeihilfe := by
  unfold rechtslage
  have : Grundlagen.Datum.le zeitraum letzterGeltungstag = false :=
    Grundlagen.Datum.le_eq_false_of_lt _ _ hz
  simp [this, hu]

/-- Bis zum 31. März 2025 gilt das alte Recht, unabhängig vom Übergangsrecht. -/
theorem rechtslage_bis_ende (zeitraum : Datum) (u : Uebergang) (hz : Grundlagen.Datum.le zeitraum letzterGeltungstag = true) :
    rechtslage zeitraum u = .altesRecht := by
  simp [rechtslage, hz]

/-- Ist die Rechtslage `nurBeihilfe`, gibt es weder Weiterbildungsgeld noch Bildungsteilzeitgeld nach
    §§ 26, 26a AlVG, gleich wie gut die übrigen Voraussetzungen erfüllt sind. Die Weiterbildungsbeihilfe
    nach § 37e AMSG bleibt davon unberührt (eigenes Modul, Kann-Leistung). -/
theorem alte_geldleistung_weg (a : WbgAntrag) (b : BtzAntrag) (alg satz : Nat) :
    weiterbildungsgeld .nurBeihilfe a alg = .keiner .aufgehoben ∧
    bildungsteilzeitgeld .nurBeihilfe b satz = .keiner .aufgehoben := by
  simp [weiterbildungsgeld, bildungsteilzeitgeld, anwendbar]

/-- § 26 Abs 1 Einleitung: Das Weiterbildungsgeld ist nie niedriger als 14,53 Euro und nie niedriger
    als das Arbeitslosengeld. -/
theorem wbg_mindestens (alg : Nat) : wbgMindestens ≤ wbgTag alg ∧ alg ≤ wbgTag alg := by
  unfold wbgTag wbgMindestens
  omega

/-- Das Weiterbildungsgeld bei der Mindesthöhe: das Arbeitslosengeld über 14,53 Euro wird 1:1
    übernommen, darunter gilt der Mindestbetrag. -/
theorem wbg_gleich_alg_oder_minimum (alg : Nat) :
    wbgTag alg = alg ∨ wbgTag alg = wbgMindestens := by
  unfold wbgTag wbgMindestens
  omega

/-- § 26 Abs 1 Z 3 und § 26a Abs 1 Z 2: Die Anrechnung ist wechselseitig stimmig: Sind die bereits
    bezogenen Bildungsteilzeitgeld-Tage gerade, so ist der Rest an Bildungsteilzeitgeld das Doppelte
    des Rests an Weiterbildungsgeld (solange die Grenzen nicht überschritten sind). -/
theorem anrechnung_konsistent (w b : Nat) (hb : b % 2 = 0) (h : w + b / 2 ≤ 365) :
    btzRest w b = 2 * wbgRest w b := by
  unfold btzRest wbgRest btzJahre wbgJahr
  omega

/-- Das Weiterbildungsgeld wird nie länger als ein Jahr gezahlt: Solange die Grenze nicht
    überschritten ist, ergeben Rest, bezogene Tage und die Hälfte der Bildungsteilzeitgeld-Tage genau
    365 Tage. -/
theorem wbg_hoechstens_ein_jahr (w b : Nat) (h : w + b / 2 ≤ 365) :
    wbgRest w b + w + b / 2 = 365 := by
  unfold wbgRest wbgJahr
  omega

/-- Das Bildungsteilzeitgeld wird nie länger als zwei Jahre gezahlt: Rest, bezogene Tage und das
    Doppelte der Weiterbildungsgeld-Tage ergeben genau 730 Tage, solange die Grenze nicht überschritten
    ist. -/
theorem btz_hoechstens_zwei_jahre (w b : Nat) (h : b + 2 * w ≤ 730) :
    btzRest w b + b + 2 * w = 730 := by
  unfold btzRest btzJahre
  omega

/-- § 26a Abs 2: Mehr Stunden Reduktion ergeben nie weniger Bildungsteilzeitgeld. -/
theorem btz_monoton (r r' s : Nat) (h : r ≤ r') : btzTag r s ≤ btzTag r' s := by
  unfold btzTag
  exact Nat.mul_le_mul_right s (Nat.div_le_div_right h)

/-- § 26a Abs 2 Satz 2: Bruchteile einer Stunde werden nicht abgegolten: Für 1,5 Stunden Reduktion
    gibt es dasselbe wie für eine Stunde. -/
theorem btz_bruchteile (s : Nat) : btzTag 15 s = btzTag 10 s := by
  simp [btzTag]

/-! ## Beispiele: Nicht-Leerheit, jeder Ausgang -/

/-- Übergangsrecht: Bezug begonnen am 1. März 2025 (ja); am 1. April 2025 (nein); Vereinbarung am
    28. Februar 2025 mit Beginn der Maßnahme am 31. Mai 2025 (ja), am 1. Juni 2025 (nein), Vereinbarung
    am 1. März 2025 (nein), nichts angegeben (nein). -/
theorem uebergang_beispiele :
    uebergangErfuellt { bezugBegonnen := some ⟨2025, 3, 1⟩ } = true ∧
    uebergangErfuellt { bezugBegonnen := some ⟨2025, 4, 1⟩ } = false ∧
    uebergangErfuellt { vereinbart := some ⟨2025, 2, 28⟩, massnahmeBeginn := some ⟨2025, 5, 31⟩ } = true ∧
    uebergangErfuellt { vereinbart := some ⟨2025, 2, 28⟩, massnahmeBeginn := some ⟨2025, 6, 1⟩ } = false ∧
    uebergangErfuellt { vereinbart := some ⟨2025, 3, 1⟩, massnahmeBeginn := some ⟨2025, 5, 1⟩ } = false ∧
    uebergangErfuellt {} = false := by decide

/-- Alle drei Ausgänge der Rechtslage. -/
theorem rechtslage_beispiele :
    rechtslage ⟨2025, 2, 15⟩ {} = .altesRecht ∧
    rechtslage ⟨2025, 8, 1⟩ { bezugBegonnen := some ⟨2025, 3, 10⟩ } = .uebergangsrecht ∧
    rechtslage ⟨2027, 1, 1⟩ {} = .nurBeihilfe := by decide

/-- Ein Weiterbildungsgeld nach Übergangsrecht: 34 Jahre, 100 Wochen Beschäftigung, 20 Stunden
    Kurs, zwölf Monate im karenzierten Arbeitsverhältnis. Arbeitslosengeld 30 Euro: gebührt 30 Euro. -/
theorem wbg_gebuehrt_beispiel :
    weiterbildungsgeld .uebergangsrecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 12 } 3000
      = .gebuehrt 3000 := by decide

/-- Unter dem Mindestbetrag wird der Mindestbetrag gezahlt: Arbeitslosengeld 9 Euro, Weiterbildungsgeld
    14,53 Euro. -/
theorem wbg_mindestbetrag_beispiel :
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 12 } 900
      = .gebuehrt 1453 := by decide

/-- Jeder Grund bei Weiterbildungsgeld: aufgehoben, Anwartschaft, Maßnahme (15 Stunden), Vorbeschäftigung
    (fünf Monate), schädliche Beschäftigung, Ausbildungseinkünfte über 1,5 mal Grenze, Bezugsdauer. -/
theorem wbg_gruende :
    weiterbildungsgeld .nurBeihilfe
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 12 } 3000
      = .keiner .aufgehoben ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨30, 20⟩, wochenstunden := 20, beschaeftigtMonate := 12 } 3000
      = .keiner .keineAnwartschaft ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 15, beschaeftigtMonate := 12 } 3000
      = .keiner .massnahmeZuGering ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 5 } 3000
      = .keiner .vorbeschaeftigungZuKurz ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 12,
        andereBeschaeftigung := true } 3000 = .keiner .schaedlicheBeschaeftigung ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 12,
        ausbildungseinkuenfte := 100000, geringfuegigkeitsgrenze := 50000 } 3000
      = .keiner .ausbildungseinkuenfteZuHoch ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 12,
        wbgBezogen := 365 } 3000 = .keiner .bezugsdauerErschoepft := by decide

/-- Geringfügige Beschäftigung schadet nicht, 16 Stunden bei Kinderbetreuung reichen, zusätzliche
    Lernzeit ersetzt Stunden, im Saisonbetrieb genügen drei Monate. -/
theorem wbg_ausnahmen :
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 12,
        andereBeschaeftigung := true, geringfuegig := true } 3000 = .gebuehrt 3000 ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 16, beschaeftigtMonate := 12,
        betreuung := true } 3000 = .gebuehrt 3000 ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 8, beschaeftigtMonate := 12,
        zusatzLernzeit := true } 3000 = .gebuehrt 3000 ∧
    weiterbildungsgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 20, beschaeftigtMonate := 3,
        saison := true } 3000 = .gebuehrt 3000 := by decide

/-- Bildungsteilzeitgeld: 15 Stunden Reduktion, Satz 76 Cent (Grundbetrag ohne Aufwertung):
    11,40 Euro täglich. Betrieb mit 30 Beschäftigten, drei andere in Bildungsteilzeit. -/
theorem btz_gebuehrt_beispiel :
    bildungsteilzeitgeld .uebergangsrecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        belegschaft := 30, andereInBtz := 3, reduktionZehntelstunden := 150 } 76
      = .gebuehrt 1140 := by decide

/-- Jeder Grund bei Bildungsteilzeitgeld, auch die Betriebsgrenze (vier andere im Betrieb mit 30
    Beschäftigten; die Schwelle über 50 Beschäftigten siehe `schwelle_beispiele`) und Zustimmung. -/
theorem btz_gruende :
    bildungsteilzeitgeld .nurBeihilfe
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        belegschaft := 30, reduktionZehntelstunden := 150 } 76 = .keiner .aufgehoben ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨30, 20⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        belegschaft := 30, reduktionZehntelstunden := 150 } 76 = .keiner .keineAnwartschaft ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 9, gleicheArbeitszeitMonate := 12,
        belegschaft := 30, reduktionZehntelstunden := 150 } 76 = .keiner .massnahmeZuGering ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 5,
        belegschaft := 30, reduktionZehntelstunden := 150 } 76 = .keiner .vorbeschaeftigungZuKurz ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        entgeltUeberGrenze := false, belegschaft := 30, reduktionZehntelstunden := 150 } 76
      = .keiner .entgeltNichtUeberGrenze ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        andereBeschaeftigung := true, belegschaft := 30, reduktionZehntelstunden := 150 } 76
      = .keiner .schaedlicheBeschaeftigung ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        ausbildungseinkuenfte := 100000, geringfuegigkeitsgrenze := 50000, belegschaft := 30,
        reduktionZehntelstunden := 150 } 76 = .keiner .ausbildungseinkuenfteZuHoch ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        belegschaft := 30, andereInBtz := 4, reduktionZehntelstunden := 150 } 76
      = .keiner .betriebsgrenzeOhneZustimmung ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        belegschaft := 30, andereInBtz := 4, regionalbeirat := true,
        reduktionZehntelstunden := 150 } 76 = .gebuehrt 1140 ∧
    bildungsteilzeitgeld .altesRecht
      { alter := 34, zeiten := ⟨100, 52⟩, wochenstunden := 10, gleicheArbeitszeitMonate := 12,
        belegschaft := 30, reduktionZehntelstunden := 150, btzBezogen := 730 } 76
      = .keiner .bezugsdauerErschoepft := by decide

/-- Die Schwellenwerte: Bis 50 Beschäftigte vier, darüber mehr als 8 vH (60 Beschäftigte: 5 sind
    mehr als 4,8, 4 nicht). -/
theorem schwelle_beispiele :
    schwelleErreicht 50 4 = true ∧ schwelleErreicht 50 3 = false ∧
    schwelleErreicht 60 5 = true ∧ schwelleErreicht 60 4 = false := by decide

/-- Die gegenseitige Anrechnung: 120 Tage Weiterbildungsgeld lassen 490 Tage Bildungsteilzeitgeld
    offen; 240 Tage Bildungsteilzeitgeld lassen 245 Tage Weiterbildungsgeld offen. -/
theorem rest_beispiel : btzRest 120 0 = 490 ∧ wbgRest 0 240 = 245 := by decide

/-- Studiumsnachweis: acht bzw. vier ECTS-Punkte. -/
theorem studium_beispiele :
    wbgStudiumNachweis 8 = true ∧ wbgStudiumNachweis 7 = false ∧
    btzStudiumNachweis 4 = true ∧ btzStudiumNachweis 3 = false := by decide

end AustrianLawLean.AlVG.Weiterbildungsgeld
