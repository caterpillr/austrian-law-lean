import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Datum

/-!
# Arbeitslosengeld: Versicherung, Anwartschaft, Bezugsdauer und Höhe (§§ 1, 14, 18, 21 AlVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitslosenversicherungsgesetz 1977
(Gesetzesnummer 10008407): § 1 (`NOR40269857`), § 14 (`NOR40210695`), § 18 (`NOR40262564`), § 21
(`NOR40270644`).

Zitate:
* **§ 1 Abs 1 lit a AlVG:** „Für den Fall der Arbeitslosigkeit versichert (arbeitslosenversichert)
  sind a) Dienstnehmer, die bei einem oder mehreren Dienstgebern beschäftigt sind,“ und „b) Lehrlinge,“
* **§ 1 Abs 2 lit d AlVG:** „Ausgenommen von der Arbeitslosenversicherungspflicht sind […] d) (Freie)
  Dienstnehmer und Heimarbeiter, die nach der Höhe des Entgelts geringfügig beschäftigt sind und nicht
  der Pflichtversicherung nach § 1a unterliegen;“
* **§ 1 Abs 4 Satz 1 AlVG:** „Bei der Beurteilung der Frage, ob eine Beschäftigung als geringfügig
  gilt, ist § 5 Abs. 2 ASVG sinngemäß anzuwenden.“
* **§ 14 Abs 1 AlVG:** „Bei der erstmaligen Inanspruchnahme von Arbeitslosengeld ist die Anwartschaft
  erfüllt, wenn der Arbeitslose in den letzten 24 Monaten vor Geltendmachung des Anspruches
  (Rahmenfrist) insgesamt 52 Wochen im Inland arbeitslosenversicherungspflichtig beschäftigt war.
  Handelt es sich jedoch um einen Arbeitslosen, der das Arbeitslosengeld vor Vollendung des 25.
  Lebensjahres beantragt, ist die Anwartschaft auf Arbeitslosengeld auch dann erfüllt, wenn der
  Arbeitslose in den letzten zwölf Monaten vor Geltendmachung des Anspruches (Rahmenfrist) insgesamt 26
  Wochen im Inland arbeitslosenversicherungspflichtig beschäftigt war.“
* **§ 14 Abs 2 AlVG:** „Bei jeder weiteren Inanspruchnahme des Arbeitslosengeldes ist die Anwartschaft
  erfüllt, wenn der Arbeitslose in den letzten 12 Monaten vor Geltendmachung des Anspruches
  (Rahmenfrist) insgesamt 28 Wochen im Inland arbeitslosenversicherungspflichtig beschäftigt war. Die
  Anwartschaft ist im Falle einer weiteren Inanspruchnahme auch dann erfüllt, wenn der Arbeitslose die
  Anwartschaft gemäß § 14 Abs. 1 erster Satz erfüllt.“
* **§ 18 Abs 1 AlVG:** „Das Arbeitslosengeld wird für 20 Wochen gewährt. Es wird für 30 Wochen
  gewährt, wenn vor Geltendmachung des Anspruches arbeitslosenversicherungspflichtige Beschäftigungen in
  der Dauer von 156 Wochen nachgewiesen werden.“
* **§ 18 Abs 2 AlVG:** „Die Bezugsdauer erhöht sich a) auf 39 Wochen, wenn in den letzten zehn Jahren
  vor Geltendmachung des Anspruches arbeitslosenversicherungspflichtige Beschäftigungen von 312 Wochen
  nachgewiesen werden und der Arbeitslose bei Geltendmachung des Anspruches das 40. Lebensjahr vollendet
  hat, b) auf 52 Wochen, wenn in den letzten 15 Jahren vor der Geltendmachung des Anspruches
  arbeitslosenversicherungspflichtige Beschäftigungen von 468 Wochen nachgewiesen werden und der
  Arbeitslose bei Geltendmachung des Anspruches das 50. Lebensjahr vollendet hat, c) auf 78 Wochen nach
  Absolvierung einer beruflichen Maßnahme der Rehabilitation aus der gesetzlichen Sozialversicherung,
  die nach dem 31. Dezember 2010 begonnen hat.“
* **§ 18 Abs 3 AlVG:** „Bei der Festsetzung der Bezugsdauer sind die im § 14 Abs. 4 angeführten Zeiten
  zu berücksichtigen.“
* **§ 21 Abs 1 AlVG (Auszug):** „[…] Sonderzahlungen im Sinne der gesetzlichen Sozialversicherung
  (§ 49 ASVG) sind pauschal durch Hinzurechnung eines Sechstels zu den jeweiligen Beitragsgrundlagen
  aus laufendem Entgelt zu berücksichtigen. Durch Teilung des Entgelts der gesamten Beitragsgrundlagen
  (einschließlich Sonderzahlungen) durch zwölf ergibt sich das monatliche Bruttoeinkommen.“
* **§ 21 Abs 3 Satz 1 und 2 AlVG:** „Als Grundbetrag des Arbeitslosengeldes gebühren täglich 55 vH des
  täglichen Nettoeinkommens, kaufmännisch gerundet auf einen Cent. Zur Ermittlung des täglichen
  Nettoeinkommens ist das nach Abs. 1 oder Abs. 2 ermittelte monatliche Bruttoeinkommen um die zum
  Zeitpunkt der Geltendmachung für einen alleinstehenden Angestellten maßgeblichen sozialen Abgaben und
  die maßgebliche Einkommensteuer unter Berücksichtigung der ohne Antrag gebührenden Freibeträge zu
  vermindern und sodann mit zwölf zu vervielfachen und durch 365 zu teilen.“
* **§ 21 Abs 4 AlVG:** „Das tägliche Arbeitslosengeld gebührt einschließlich eines allenfalls
  erforderlichen Ergänzungsbetrages mindestens in der Höhe eines Dreißigstels des Betrages, der dem
  Richtsatz gemäß § 293 Abs. 1 lit. a lit. bb ASVG entspricht, soweit dadurch die Obergrenzen gemäß Abs. 5
  nicht überschritten werden, kaufmännisch gerundet auf einen Cent.“
* **§ 21 Abs 5 AlVG:** „Das tägliche Arbeitslosengeld gebührt Arbeitslosen mit Anspruch auf
  Familienzuschläge höchstens in der Höhe von 80 vH des täglichen Nettoeinkommens, kaufmännisch gerundet
  auf einen Cent. Das tägliche Arbeitslosengeld gebührt Arbeitslosen ohne Anspruch auf Familienzuschläge
  höchstens in der Höhe von 60 vH des täglichen Nettoeinkommens, kaufmännisch gerundet auf einen Cent.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

BGBl. I Nr. 137/2026 (kundgemacht am 29. Dezember 2026, am 30. Dezember 2026 im RIS noch nicht konsolidiert) fasst § 21
Abs 3 neu; er tritt am 1. Jänner 2027 in Kraft (§ 79 Abs 195). Wortlaut der Kundmachung, soweit er sich ändert: *Beim Abzug der
sozialen Abgaben sind die jeweils geltenden gesetzlichen Dienstnehmerbeitragssätze ohne Berücksichtigung einkommens-,
alters- oder berufsbezogener Beitragsermäßigungen und Beitragsbefreiungen anzuwenden. Der Arbeitslosenversicherungsbeitrag
ist einheitlich mit 2,95 Prozent, die Arbeiterkammerumlage und der Wohnbauförderungsbeitrag einheitlich jeweils mit 0,5
Prozent anzusetzen.* Die Abgabenliste nennt dort die Kranken-, Pensions- und Arbeitslosenversicherung, die
Arbeiterkammerumlage und den Wohnbauförderungsbeitrag; der Grundbetrag bleibt 55 Prozent des täglichen Nettoeinkommens.
Außerdem ergänzt das Gesetz § 21 Abs 1 Z 5 rückwirkend ab 1. Jänner 2026 (Weiterbildungsbeihilfe während einer
Bildungsteilzeit) und fügt § 81 Abs 21 an (Nachzahlung zu niedrig bemessener Leistungen nach VwGH 3. 7. 2026,
Ra 2023/08/0148).

## Rechtsprechung

VwGH, Abfragen `ris.py judikatur "AlVG 1977 §14" --gericht Vwgh` (90 Treffer, die ersten zehn gesehen)
und `"ASVG §5 Abs2"` (siehe `ASVG.Pflichtversicherung`). VwGH 17. 12. 2024, Ra 2024/08/0124
(ECLI:AT:VWGH:2024:RA2024080124.L01), wörtlich: Nach der Aufhebung der Wortfolge „Abs. 2“ in § 1 Abs. 4 AlVG (VfGH 6. 3. 2023, G 296/2022) seien »alle Dienstnehmerinnen und Dienstnehmer, die aus einer oder mehreren Beschäftigungen ein Entgelt erzielen, das die Geringfügigkeitsgrenze des § 5 Abs. 2 ASVG übersteigt, gemäß § 1 Abs. 1 lit. a AlVG arbeitslosenversichert«; die Pflichtversicherung bestehe »auch
für geringfügige Beschäftigungsverhältnisse, wenn das daraus zustehende Entgelt zusammen mit dem Entgelt
aus weiteren (geringfügigen oder vollversicherten) Beschäftigungsverhältnissen über der
Geringfügigkeitsgrenze liegt«. VwGH 17. 12. 2024, Ra 2022/08/0057
(ECLI:AT:VWGH:2024:RA2022080057.L01) zur Anwartschaft nach § 14 Abs 4 lit b: Die Zeit, in der sich ein Rahmenfristerstreckungstatbestand »mit einer nach § 14 Abs. 4 lit. b AIVG potentiell zur Anwartschaft
zählenden Zeit […] deckt, ist im ersten Schritt nicht als rahmenfristverlängernd heranzuziehen«.
(Rahmenfristerstreckung nach § 15 ist nicht modelliert.)

## Befunde

* **Geringfügig ist nur versicherungsfrei, solange es allein bleibt (`alv_nur_ueber_grenze`):** Die
  Arbeitslosenversicherungspflicht tritt ein, wenn das Entgelt aus allen Beschäftigungen zusammen die
  Geringfügigkeitsgrenze übersteigt (Modell der Summenregel nach VwGH Ra 2024/08/0124).
* **Zuerst die große, dann die kleine Anwartschaft (`jung_nie_schlechter`):** Wer das Arbeitslosengeld
  vor dem 25. Geburtstag beantragt, erfüllt die Anwartschaft nie schwerer als eine ältere Person mit
  denselben Zeiten; mit 26 Wochen in den letzten zwölf Monaten schon, ältere brauchen bei der
  erstmaligen Inanspruchnahme 52 Wochen in 24 Monaten (`anwartschaft_beispiele`).
* **Bezugsdauer: 20, 30, 39, 52 oder 78 Wochen (`bezugsdauer_werte`):** Nach 156 Wochen (drei Jahren)
  Beschäftigung sind es 30 Wochen (`drei_jahre_30_wochen`); mehr Versicherungszeit, höheres Alter und die
  Rehabilitation verkürzen die Bezugsdauer nie (`bezugsdauer_monoton`).
* **Das Tagesgeld hat eine Deckelung (`tagessatz_hoechstens_obergrenze`):** Ohne Familienzuschläge ist
  es höchstens 60 %, mit Anspruch darauf höchstens 80 % des täglichen Nettoeinkommens; der Ergänzungsbetrag
  bis zum Dreißigstel des Richtsatzes (2026: 43,61 Euro) wird dieser Obergrenze untergeordnet. Wer wenig
  verdient hat, bekommt daher die Obergrenze, nicht das Existenzminimum (`geringes_netto_obergrenze`).
  Bei höherem Netto steigt das Arbeitslosengeld mit (`tagessatz_monoton`).

**Annahmen:** (1) Wochen der letzten 24, zwölf, 120 und 180 Monate sind Eingaben, die der Aufrufer nach
§ 14 Abs 4 und § 18 Abs 3 (angerechnete Zeiten) bereits zusammengezählt hat. (2) Das tägliche
Nettoeinkommen (Abs 3 Satz 2: Abgaben und Einkommensteuer) ist ein Parameter in Cent; das Modell rechnet
das Brutto nicht in Netto um. `nettoTag` rechnet ein Monatsnetto mit zwölf mal und durch 365 (abgerundet).
(3) Rundung „kaufmännisch“ auf Cent: halbe Cent werden aufgerundet. (4) Familienzuschläge (§ 20) sind
ein Parameter (`Option`: kein Anspruch oder Betrag pro Tag).

## Mutationstest

Geprüft am 30. Dezember 2026 mit tools/mutiere.py für die neue Definition `nettoAbzugssaetze`: 16 Mutanten, 14 gültig, 14 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition).

## Nicht modelliert

* § 81 Abs 21 (BGBl. I Nr. 137/2026): *Soweit Leistungen für vor dem 1. Jänner 2027 liegende Anspruchs- oder
  Leistungszeiträume nach der im Erkenntnis des Verwaltungsgerichtshofes vom 3. Juli 2026, Ra 2023/08/0148, dargelegten
  Rechtsanschauung zu niedrig bemessen wurden, sind diese gemäß § 24 Abs. 2 und § 25 Abs. 6 von Amts wegen zu berichtigen
  und nachzuzahlen. Für diese Berichtigungen und Nachzahlungen ist der Lauf der Fristen nach § 24 Abs. 2 und § 25 Abs. 6 ab
  22. September 2026 bis zur vollständigen Berichtigung und Nachzahlung im jeweiligen Fall gehemmt.* (Verfahren von Amts
  wegen mit Verweisen auf § 24 und § 25, die hier nicht modelliert sind.)
* Die Arbeitslosigkeit selbst (§ 12), Arbeitsfähigkeit, Arbeitswilligkeit und Verfügbarkeit (§ 7),
  Ausschluss, Ruhen und Sperrfristen (§§ 10, 11, 16), die Rahmenfristerstreckung (§ 15), die Höhe der
  Familienzuschläge (§ 20), die Höchstbeitragsgrundlage als Deckel des Einkommens (§ 21 Abs 3 Satz 3), die
  Aufwertung älterer Beitragsgrundlagen (§ 21 Abs 1) und die Aussparung einzelner Monate (Abs 1 Z 1 bis
  8), die Sonderregeln für Altersgruppen (§ 21 Abs 8), Zuverdienst (§ 21a).
* Die Verlängerung der Bezugsdauer durch Maßnahmen (§ 18 Abs 4 bis 10) und Weiterbildungsgeld.
* Die Ausnahmen des § 1 Abs 2 AlVG außer der Geringfügigkeit (als Parameter `sonstigeAusnahme`). Dazu gehört
  lit e (Personen mit Anspruch auf eine Leistung nach § 22 Abs 1 AlVG, Pensionisten): In der Fassung
  ab 1. Jänner 2027 (`NOR40280219`) entfallen in lit e die Ausnahme für die Korridorpension („ausgenommen
  die Korridorpension“) und die Altersgrenze (ein Jahr nach dem gesetzlichen Mindestalter für eine
  Korridorpension). Abs 1 lit a und b, Abs 2 lit d und Abs 4 sind wörtlich gleich; die Änderung betrifft
  nur den Parameter `sonstigeAusnahme`, nicht die Rechenregeln des Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 14, 18, 21 AlVG, VwGH Ra 2024/08/0124 | `jung_nie_schlechter`, `bezugsdauer_monoton`, `tagessatz_hoechstens_obergrenze`, `tagessatz_monoton`

namespace AustrianLawLean.AlVG.Arbeitslosengeld

open ASVG.Pflichtversicherung

/-- Arbeitslosenversichert nach § 1 Abs 1 lit a und b, Abs 2 lit d, Abs 4 AlVG: Dienstnehmer, freie
    Dienstnehmer (§ 1 Abs 8), Lehrlinge und Heimarbeiter sind es, wenn die Beschäftigung nicht
    geringfügig ist (Summenregel, siehe `ASVG.Pflichtversicherung.geringfuegig`) und keine andere
    Ausnahme des § 1 Abs 2 vorliegt (Parameter `sonstigeAusnahme`). -/
def arbeitslosenversichert (grenze : Nat) (b : Beschaeftigung) (andere : Nat) : Bool :=
  decide (b.art ≠ .weder) && !b.sonstigeAusnahme && !geringfuegig grenze b andere

/-- Beschäftigungszeiten in den Rahmenfristen (Wochen im Inland, arbeitslosenversicherungspflichtig,
    einschließlich der nach § 14 Abs 4 angerechneten Zeiten). -/
structure Zeiten where
  /-- Wochen in den letzten 24 Monaten vor Geltendmachung. -/
  wochen24 : Nat
  /-- Wochen in den letzten 12 Monaten vor Geltendmachung. -/
  wochen12 : Nat
  deriving DecidableEq, Repr

/-- Anwartschaft nach § 14 Abs 1 und 2 AlVG. `erstmalig` ist die erstmalige Inanspruchnahme (Abs 1);
    `alter` in vollendeten Lebensjahren bei Antragstellung. Erstmalig: 52 Wochen in 24 Monaten, unter 25
    Jahren auch 26 Wochen in zwölf Monaten. Weitere Inanspruchnahme: 28 Wochen in zwölf Monaten oder die
    Anwartschaft nach Abs 1 Satz 1 (52 Wochen in 24 Monaten). -/
def anwartschaft (erstmalig : Bool) (alter : Nat) (z : Zeiten) : Bool :=
  if erstmalig then decide (52 ≤ z.wochen24) || (decide (alter < 25) && decide (26 ≤ z.wochen12))
  else decide (28 ≤ z.wochen12) || decide (52 ≤ z.wochen24)

/-- Vorzeiten für die Bezugsdauer (§ 18 AlVG), in Wochen und Jahren. -/
structure Vorzeiten where
  /-- Arbeitslosenversicherungspflichtige Beschäftigung vor Geltendmachung insgesamt (Abs 1). -/
  wochenGesamt : Nat
  /-- Davon in den letzten zehn Jahren (Abs 2 lit a). -/
  wochen10Jahre : Nat
  /-- Davon in den letzten 15 Jahren (Abs 2 lit b). -/
  wochen15Jahre : Nat
  /-- Vollendete Lebensjahre bei Geltendmachung. -/
  alter : Nat
  /-- Berufliche Rehabilitation aus der gesetzlichen Sozialversicherung absolviert (begonnen nach dem
      31. 12. 2010), Abs 2 lit c. -/
  rehabilitation : Bool := false
  deriving DecidableEq, Repr

/-- Bezugsdauer in Wochen (§ 18 Abs 1 und 2 AlVG): 20; 30 bei 156 Wochen Beschäftigung; 39 bei 312
    Wochen in zehn Jahren und Alter mindestens 40; 52 bei 468 Wochen in 15 Jahren und Alter mindestens
    50; 78 nach Rehabilitation. „Erhöht sich“ heißt: es gilt die längste zutreffende Dauer. -/
def bezugsdauer (v : Vorzeiten) : Nat :=
  max (max (if 156 ≤ v.wochenGesamt then 30 else 20)
           (if 312 ≤ v.wochen10Jahre ∧ 40 ≤ v.alter then 39 else 0))
      (max (if 468 ≤ v.wochen15Jahre ∧ 50 ≤ v.alter then 52 else 0)
           (if v.rehabilitation then 78 else 0))

/-- Kaufmännisch gerundet: `x · n / 100` auf eine ganze Zahl gerundet (Hälften nach oben). -/
def prozent (n x : Nat) : Nat := (x * n + 50) / 100

/-- Monatliches Bruttoeinkommen aus den Beitragsgrundlagen der letzten Kalendermonate (§ 21 Abs 1 und
    2 AlVG): Jede Grundlage aus laufendem Entgelt plus ein Sechstel für die Sonderzahlungen, geteilt
    durch die Zahl der Monate (zwölf bei vollem Zeitraum; Abs 2: so viele, wie vorliegen); abgerundet. -/
def monatsBrutto (bgl : List Nat) : Nat :=
  ((bgl.map fun b => b + b / 6).foldl (· + ·) 0) / bgl.length

/-- Tägliches Nettoeinkommen aus dem monatlichen Netto (§ 21 Abs 3 Satz 2: mit zwölf vervielfachen und
    durch 365 teilen), abgerundet, in Cent. -/
def nettoTag (nettoMonat : Nat) : Nat := nettoMonat * 12 / 365

/-- Die fest angesetzten Sätze beim Abzug der Abgaben vom Bruttoeinkommen (§ 21 Abs 3 in der Fassung BGBl. I Nr. 137/2026),
    in Hundertstel Prozent, nach dem Tag der Geltendmachung: Arbeitslosenversicherung 2,95 %, Arbeiterkammerumlage und
    Wohnbauförderungsbeitrag je 0,5 %. Vor dem 1. Jänner 2027 nennt der Text keine festen Sätze (`none`). -/
def nettoAbzugssaetze (geltendmachung : Grundlagen.Datum) : Option (Nat × Nat × Nat) :=
  if Grundlagen.Datum.le ⟨2027, 1, 1⟩ geltendmachung then some (295, 50, 50) else none

/-- Befund: Ab 1. Jänner 2027 stehen die Sätze fest, am Tag davor nennt der Text keine. -/
theorem netto_abzugssaetze_ab_2027 :
    nettoAbzugssaetze ⟨2026, 12, 31⟩ = none ∧ nettoAbzugssaetze ⟨2027, 1, 1⟩ = some (295, 50, 50) := by
  decide

/-- Grundbetrag je Tag (§ 21 Abs 3 Satz 1): 55 % des täglichen Nettoeinkommens. -/
def grundbetrag (netto : Nat) : Nat := prozent 55 netto

/-- Ein Dreißigstel des Richtsatzes (§ 21 Abs 4), kaufmännisch gerundet, in Cent. -/
def mindestTag (richtsatz : Nat) : Nat := (richtsatz + 15) / 30

/-- Obergrenze je Tag (§ 21 Abs 5): 80 % mit, 60 % ohne Anspruch auf Familienzuschläge. -/
def obergrenze (mitFamilienzuschlag : Bool) (netto : Nat) : Nat :=
  prozent (if mitFamilienzuschlag then 80 else 60) netto

/-- Das tägliche Arbeitslosengeld in Cent (§ 21 Abs 3 bis 5 AlVG): Grundbetrag, wenn nötig auf das
    Dreißigstel des Richtsatzes ergänzt, zuzüglich Familienzuschlag (`none`: kein Anspruch darauf),
    insgesamt höchstens die Obergrenze. -/
def tagessatz (richtsatz netto : Nat) (familienzuschlag : Option Nat) : Nat :=
  min (max (grundbetrag netto) (mindestTag richtsatz) + familienzuschlag.getD 0)
      (obergrenze familienzuschlag.isSome netto)

/-- Befund: Wer arbeitslosenversichert ist, ist im Sinn des Modells nicht geringfügig beschäftigt
    (`ASVG.Pflichtversicherung.geringfuegig`). Das ist der Fall, wenn das Entgelt (mit weiteren
    Beschäftigungen) die Geringfügigkeitsgrenze übersteigt; es gilt aber auch für Lehrlinge (nie
    geringfügig) und bei Teilmonat oder Kurzarbeit nach § 5 Abs 3 Z 1 ASVG (dann gilt die Beschäftigung
    nicht als geringfügig, auch wenn das Entgelt die Grenze nicht übersteigt). -/
theorem alv_nur_ueber_grenze (grenze : Nat) (b : Beschaeftigung) (andere : Nat)
    (h : arbeitslosenversichert grenze b andere = true) :
    geringfuegig grenze b andere = false := by
  simp only [arbeitslosenversichert, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.2

/-- Befund: Ein Dienstnehmer mit 300 Euro bei zwei Dienstgebern (zusammen 600 Euro) ist
    arbeitslosenversichert, einer mit 300 Euro allein nicht. -/
theorem alv_summenregel :
    arbeitslosenversichert grenze2026 { art := .dienstnehmer, entgelt := 30000 } 30000 = true ∧
    arbeitslosenversichert grenze2026 { art := .dienstnehmer, entgelt := 30000 } 0 = false := by
  decide

/-- Befund: Wer das Arbeitslosengeld vor dem 25. Geburtstag beantragt, erfüllt die Anwartschaft nie
    schwerer als eine ältere Person mit denselben Zeiten. -/
theorem jung_nie_schlechter (erstmalig : Bool) (alter alter' : Nat) (z : Zeiten) (h : alter ≤ alter')
    (hok : anwartschaft erstmalig alter' z = true) : anwartschaft erstmalig alter z = true := by
  cases erstmalig <;> simp [anwartschaft] at hok ⊢
  · exact hok
  · omega

/-- Befund: Mehr Beschäftigungszeit macht die Anwartschaft nie unerfüllt. -/
theorem anwartschaft_monoton (erstmalig : Bool) (alter : Nat) (z z' : Zeiten)
    (h24 : z.wochen24 ≤ z'.wochen24) (h12 : z.wochen12 ≤ z'.wochen12)
    (hok : anwartschaft erstmalig alter z = true) : anwartschaft erstmalig alter z' = true := by
  cases erstmalig <;> simp only [anwartschaft] at hok ⊢ <;>
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, ite_true, ite_false,
      Bool.false_eq_true] at hok ⊢ <;> omega

/-- Befund: Beispiele zur Anwartschaft: 52 Wochen in 24 Monaten genügen immer (erstmalig und weiter);
    26 Wochen in zwölf Monaten nur unter 25 Jahren und erstmalig; 28 Wochen in zwölf Monaten nur bei
    weiterer Inanspruchnahme. -/
theorem anwartschaft_beispiele :
    anwartschaft true 40 ⟨52, 40⟩ = true ∧ anwartschaft false 40 ⟨52, 0⟩ = true ∧
    anwartschaft true 24 ⟨26, 26⟩ = true ∧ anwartschaft true 25 ⟨26, 26⟩ = false ∧
    anwartschaft true 24 ⟨25, 25⟩ = false ∧
    anwartschaft false 40 ⟨28, 28⟩ = true ∧ anwartschaft false 40 ⟨27, 27⟩ = false ∧
    anwartschaft true 40 ⟨28, 28⟩ = false := by
  decide

/-- Befund: Die Bezugsdauer ist immer eine von 20, 30, 39, 52 oder 78 Wochen. -/
theorem bezugsdauer_werte (v : Vorzeiten) :
    bezugsdauer v = 20 ∨ bezugsdauer v = 30 ∨ bezugsdauer v = 39 ∨ bezugsdauer v = 52 ∨
      bezugsdauer v = 78 := by
  simp only [bezugsdauer]
  repeat' split
  all_goals omega

/-- Befund: Mehr Versicherungszeit, höheres Alter und eine Rehabilitation verkürzen die Bezugsdauer
    nie. -/
theorem bezugsdauer_monoton (v v' : Vorzeiten) (h1 : v.wochenGesamt ≤ v'.wochenGesamt)
    (h2 : v.wochen10Jahre ≤ v'.wochen10Jahre) (h3 : v.wochen15Jahre ≤ v'.wochen15Jahre)
    (h4 : v.alter ≤ v'.alter) (h5 : v.rehabilitation = true → v'.rehabilitation = true) :
    bezugsdauer v ≤ bezugsdauer v' := by
  simp only [bezugsdauer]
  repeat' split
  all_goals first | omega | (simp_all; done) | skip
  all_goals simp_all

/-- Befund (Frage „Wie lange bekomme ich Arbeitslosengeld nach 3 Jahren Arbeit?“): Nach 156 Wochen
    (drei Jahre mal 52) arbeitslosenversicherungspflichtiger Beschäftigung, mit 30 Jahren, sind es 30
    Wochen; nach 155 Wochen nur 20; ab Vollendung des 40. Lebensjahres mit 312 Wochen in zehn Jahren 39 (mit 39 Jahren 30). -/
theorem drei_jahre_30_wochen :
    bezugsdauer { wochenGesamt := 156, wochen10Jahre := 156, wochen15Jahre := 156, alter := 30 } = 30 ∧
    bezugsdauer { wochenGesamt := 155, wochen10Jahre := 155, wochen15Jahre := 155, alter := 30 } = 20 ∧
    bezugsdauer { wochenGesamt := 312, wochen10Jahre := 312, wochen15Jahre := 312, alter := 40 } = 39 ∧
    bezugsdauer { wochenGesamt := 312, wochen10Jahre := 312, wochen15Jahre := 312, alter := 39 } = 30 ∧
    bezugsdauer { wochenGesamt := 468, wochen10Jahre := 312, wochen15Jahre := 468, alter := 50 } = 52 ∧
    bezugsdauer { wochenGesamt := 10, wochen10Jahre := 10, wochen15Jahre := 10, alter := 30,
                  rehabilitation := true } = 78 := by
  decide

/-- Befund: Das tägliche Arbeitslosengeld liegt nie über der Obergrenze: Ohne Anspruch auf
    Familienzuschläge sind es höchstens 60 %, mit Anspruch höchstens 80 % des täglichen Nettoeinkommens
    (kaufmännisch gerundet). -/
theorem tagessatz_hoechstens_obergrenze (r n : Nat) (fz : Option Nat) :
    tagessatz r n fz ≤ obergrenze fz.isSome n := by
  simp only [tagessatz]
  omega

/-- Befund: Die Obergrenze mit Familienzuschlägen (80 %) ist nie niedriger als ohne (60 %). -/
theorem obergrenze_mit_nie_niedriger (n : Nat) : obergrenze false n ≤ obergrenze true n := by
  simp only [obergrenze, prozent]
  simp only [Bool.false_eq_true, ite_false, ite_true]
  omega

/-- Befund: Ohne Familienzuschläge ist das Tagesgeld mindestens der Grundbetrag, wenn der unter der
    Obergrenze liegt, sonst die Obergrenze: Es ist nie niedriger als das Kleinere von Grundbetrag und
    Obergrenze. -/
theorem tagessatz_mindestens_grundbetrag (r n : Nat) :
    min (grundbetrag n) (obergrenze false n) ≤ tagessatz r n none := by
  simp only [tagessatz, Option.getD_none, Option.isSome_none, Nat.add_zero]
  omega

/-- Befund: Bei höherem Nettoeinkommen ist das Arbeitslosengeld nie niedriger (gleicher Richtsatz,
    gleicher Familienzuschlag). -/
theorem tagessatz_monoton (r n n' : Nat) (fz : Option Nat) (h : n ≤ n') :
    tagessatz r n fz ≤ tagessatz r n' fz := by
  cases fz <;> simp only [tagessatz, grundbetrag, mindestTag, obergrenze, prozent, Option.getD_none,
    Option.getD_some, Option.isSome_none, Option.isSome_some] <;> simp <;> omega

/-- Befund: Wer wenig verdient hat (Netto 40 Euro am Tag), bekommt die Obergrenze von 60 %, nicht das
    Dreißigstel des Richtsatzes (43,61 Euro): 24,00 Euro am Tag; bei 100 Euro Netto sind es 55,00 Euro
    Grundbetrag. -/
theorem geringes_netto_obergrenze :
    mindestTag ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 = 4361 ∧
    tagessatz ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 4000 none = 2400 ∧
    tagessatz ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 10000 none = 5500 ∧
    tagessatz ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 10000 (some 100) = 5600 ∧
    tagessatz ASVG.Beitragsgrundlage.richtsatzAlleinstehend2026 10000 (some 3000) = 8000 := by
  decide

/-- Beispiele (Nicht-Leerheit): das Monatsbrutto aus zwölf Beitragsgrundlagen zu 3 000 Euro (plus
    Sechstel: 3 500 Euro), aus sechs Monaten; das Netto am Tag aus 2 000 Euro im Monat; kaufmännische
    Rundung. -/
example :
    monatsBrutto (List.replicate 12 300000) = 350000 ∧
    monatsBrutto (List.replicate 6 300000) = 350000 ∧
    nettoTag 200000 = 6575 ∧
    prozent 55 3 = 2 ∧ prozent 55 2 = 1 ∧
    arbeitslosenversichert grenze2026 { art := .dienstnehmer, entgelt := 200000 } 0 = true := by
  decide

end AustrianLawLean.AlVG.Arbeitslosengeld
