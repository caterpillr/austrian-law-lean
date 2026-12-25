import AustrianLawLean.NTG.Tarif

/-!
# Notariatstarifgesetz (NTG): die übrigen Wertgebühren (§§ 18 Abs 2, 19, 20, 20a, 21, 22, 23, 24, 25)

Fassung: RIS, Gesamte Rechtsvorschrift für Notariatstarifgesetz (Gesetzesnummer 10002267), Fassung vom
25. Dezember 2026, CC BY 4.0. Dokumentnummern: § 18 `NOR40022020`; § 19 `NOR40022021`; § 20 `NOR40022022`;
§ 20a `NOR40114200`; § 21 `NOR40114201`; § 22 `NOR40022025`; § 23 `NOR40023534`; § 24 `NOR40022034`;
§ 25 `NOR40022035`.

Zitate (Wortlaut der Norm; die Beträge stehen in den Anmerkungen des RIS):
* **§ 18 Abs 2 NTG:** „Betrifft jedoch das Rechtsgeschäft hauptsächlich Liegenschaften, die der Land- oder
  Forstwirtschaft gewidmet sind, und dient es unmittelbar land- oder forstwirtschaftlichen Zwecken, so beträgt die
  Wertgebühr bei einer Bemessungsgrundlage“
* **§ 19 Abs 1 NTG:** „Für Verträge (Erklärungen) über Darlehen, sonstige Schuldbekenntnisse, Pfandbestellungen,
  Krediteinräumungen, Forderungsabtretungen oder Bürgschaften beträgt die Wertgebühr bei einer Bemessungsgrundlage“
* **§ 21 NTG:** „Besorgt der Notar bei Geschäften, die unter die §§ 18 Abs. 2, 19 Abs. 2 oder 20 Abs. 2 fallen, auch
  die grundbücherliche Durchführung, so hat er für die damit verbundenen Tätigkeiten bei einer Bemessungsgrundlage
  bis einschließlich 7 270 Euro Anspruch auf zwei Drittel, bei einer Bemessungsgrundlage von über 7 270 Euro Anspruch
  auf die Hälfte der ihm für diese anderen Tätigkeiten zustehenden Entlohnung.“
* **§ 23 Abs 2 NTG:** „Für jede weitere Vorlegung des Wechsels, des Schecks oder der anderen Urkunde und für die
  Nachfrage bei der Meldebehörde ist die Zeitgebühr, jedoch für die halbe Stunde nie mehr als die Wertgebühr zu
  entrichten.“
* **§ 24 Abs 2 NTG:** „Die Gebühr nach Abs. 1 gilt für die ersten zwölf Monate der Verwahrung. Für jeden angefangenen
  weiteren Monat ist ein Zwölftel der Gebühr zu entrichten.“
* **§ 25 Abs 2 NTG:** „Sind gleichzeitig die Unterschriften mehrerer Personen auf einem Schriftstück zu beglaubigen,
  so ist für die zweite und jede weitere Unterschrift nur die Hälfte der Gebühr nach Abs. 1 zu entrichten.“

## Beträge und Geltung

Alle Beträge sind die der Anmerkungen „ab 1.5.2023“ (BGBl. II Nr. 132/2023, Gesetzesnummer 20012556,
`NOR40260886`: „ein weiterer Zuschlag von 30 vH“ auf die festen Beträge in der Fassung BGBl. II Nr. 218/2010, auf
den Höchstbetrag des § 20a Abs 1 Z 14 ein Zuschlag von 33 vH). `zuschlag_2023_stimmt` rechnet für jeden
transkribierten Betrag nach, dass er 130 vH des Betrags 2010 ist, auf volle 10 Cent aufgerundet
(§ 35 NTG). Die Anlage der Verordnung ist als PDF dokumentiert und nicht gelesen. Die Beträge gelten nach § 2 Abs 2
der Verordnung für Tätigkeiten nach dem 30. April 2023 (`Tarif.geltend`); davor geben die Funktionen `none`.

## Geltungsbeginn

Die Beträge gelten für Tätigkeiten ab dem 1. Mai 2023 (BGBl. II Nr. 132/2023 § 2); die Funktionen mit Stichtag geben davor `none`,
die reinen Rechenfunktionen (`t22`, `Stufentarif.betrag`, `feilbietungAbs1`, `durchfuehrung`) kennen keinen Tag. Die §§ 17a, 19, 20,
22 bis 25 stehen in der Fassung BGBl. I Nr. 98/2001 (seit 1. Jänner 2002), §§ 20a und 21 in der Fassung BGBl. I
Nr. 141/2009 (seit 2010). Anträge auf freiwillige Feilbietung, die vor dem 1. Jänner 2009 bei Gericht eingelangt
sind, bleiben nach altem Recht (Art. XII § 1 Abs 2 BGBl. I Nr. 68/2008); das Modell prüft das nicht. § 21 gilt für
Eingaben nach dem 31. Dezember 2006 (Art. 10 § 2).

## Lesarten

* **§ 20 Abs 2 Z 7 und Z 8 (Marken im RIS verrutscht).** Zu Z 7 steht „um 6,50 Euro mehr“ ohne Anmerkung, zu Z 8
  „13,10 Euro (Anm. 5)“, obwohl Z 9 und Z 10 denselben Grundbetrag 13,10 Euro mit „Anm. 12“ (20,60 Euro) führen. Das
  Modell rechnet Z 7 mit 10,20 Euro (Anm. 5) und Z 8 mit 20,60 Euro (Anm. 12); `lesart_20_abs_2` zeigt den
  Unterschied zur Lesart nach den Marken.
* **§ 17a** („in diesem Abschnitt“) gilt für jeden umgrenzten Rahmen der §§ 19 bis 25. Ein Rest von weniger als der
  halben Stufenbreite zählt nicht. Die letzte offene Stufe mit „jedoch nie mehr, als einer Bemessungsgrundlage von …
  entspräche“ rechnet das Modell wie in `Tarif` als umgrenzten Rahmen bis zur Deckelung.
* **§ 20a Abs 1 Z 7 und Z 8** („um 14,50 Euro mehr“, ohne „je angefangene weitere“): einmaliger Zuschlag für den
  ganzen Rahmen.
* **§ 20a Abs 2 Z 8** nennt „1 090 090 Euro“; das Modell rechnet genau diesen Betrag.
* **§ 20a Abs 2 Z 7 bis Z 9** rechnet von der Gebühr nach Abs 1 samt Höchstbetrag.
* **§ 21:** ‚Entlohnung für diese anderen Tätigkeiten‘ ist eine Eingabe; der Anteil wird nach § 11 auf volle 10 Cent
  aufgerundet. Die Erhöhung im elektronischen Rechtsverkehr steht daneben (9,10 Euro).
* **Rundung nach § 11 bei Summen (§§ 24 Abs 2, 25 Abs 2):** Das Modell rundet die Summe auf; rundet man jeden
  Teilbetrag (je Monat, je weiterer Unterschrift), kommt mehr heraus (Beispiele unten).
* **§ 24 Abs 2:** Die weiteren Monate zählt der Aufrufer (jeder angefangene Monat nach den ersten zwölf); die Summe wird
  nach § 11 aufgerundet.
* **§ 25 Abs 2:** Jede weitere Unterschrift kostet die Hälfte; die Summe wird nach § 11 aufgerundet.

## Rechtsprechung

Abfrage: Oberster Gerichtshof, Rechtssätze mit der Norm „NTG“ (27 Treffer, alle gelesen, 25. Dezember 2026). Keiner
betrifft die Stufen der §§ 19 bis 25.

## Nicht modelliert

* Die Zuordnung eines Geschäfts zu einem Tarif (ob etwas eine „einfache Vollmacht“, eine Vollmacht mit den wesentlichen
  Bestimmungen oder eine Erklärung nach § 20 ist, und die Widmung land- oder forstwirtschaftlicher Liegenschaften):
  Eingabe des Aufrufers.
* § 20a Abs 3 Satz 1 (was die Gebühr der Feilbietung umfasst) und die Feilbietungen, die die Übergangsbestimmungen
  ausnehmen.
* Die Beträge für Tätigkeiten bis 30. April 2023.
* § 4 (Halbierung der Wertgebühr: beigestellter Entwurf, Bekräftigung einer Privaturkunde bei Geschäften nach den §§ 18
  bis 20 und 22, Formblatt): nur in `AustrianLawLean.NTG.Tarif` bei § 18 Abs 1 umgesetzt, nicht für die Tarife dieses
  Moduls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 Abs 2, 19, 20, 20a, 21, 22, 23, 24, 25 NTG (Tarife für Darlehen, Vollmachten, Feilbietung, Protest, Verwahrung, Beglaubigung) | `zuschlag_2023_stimmt`, `kredit_guenstiger_als_kauf`, `lesart_20_abs_2`, `verwahrung_monoton`

namespace AustrianLawLean.NTG.Sondertarife

open AustrianLawLean.Grundlagen
open AustrianLawLean.NTG.Tarif

/-! ## Gemeinsame Form der Stufentarife -/

/-- Ein Tarif: feste Grundbeträge je Obergrenze, danach Rahmen (über, bis einschließlich, Stufenbreite, Zuschlag) in
Cent. Ein einmaliger Zuschlag hat die Stufenbreite des ganzen Rahmens. `deckel` ist die höchste Bemessungsgrundlage,
die noch zählt. -/
structure Stufentarif where
  grund : List (Nat × Nat)
  rahmen : List (Nat × Nat × Nat × Nat)
  deckel : Nat

/-- Der Grundbetrag: der erste Eintrag, dessen Obergrenze `b` noch erreicht, sonst der letzte. -/
def Stufentarif.grundbetrag (t : Stufentarif) (b : Nat) : Nat :=
  match t.grund.find? (fun p => b ≤ p.1) with
  | some p => p.2
  | none => (t.grund.getLast?.map (·.2)).getD 0

/-- Die Gebühr in Cent: Grundbetrag, dazu die Zuschläge aller Rahmen nach § 17a, bis zur Deckelung. -/
def Stufentarif.betrag (t : Stufentarif) (b : Nat) : Nat :=
  let b' := min b t.deckel
  t.grundbetrag b' + (t.rahmen.map (zuschlag b')).foldr (· + ·) 0

/-- § 18 Abs 2: land- oder forstwirtschaftliche Rechtsgeschäfte. -/
def t18_2 : Stufentarif :=
  { grund := [(7000, 760), (15000, 1510)]
    rahmen :=
      [ (15000, 109000, 7000, 550), (109000, 218000, 18000, 1290), (218000, 436000, 36000, 1940),
        (436000, 727000, 73000, 2570), (727000, 2180000, 182000, 6300), (2180000, 7267000, 363000, 7560),
        (7267000, 36336000, 727000, 15110), (36336000, 72673000, 3634000, 15110),
        (72673000, 363364000, 7267000, 15110) ]
    deckel := 363364000 }

/-- § 19 Abs 1: Darlehen, Schuldbekenntnisse, Pfandbestellungen, Krediteinräumungen, Abtretungen, Bürgschaften. -/
def t19_1 : Stufentarif :=
  { grund := [(7000, 670), (15000, 1290)]
    rahmen :=
      [ (15000, 109000, 7000, 500), (109000, 218000, 18000, 1410), (218000, 436000, 36000, 1940),
        (436000, 727000, 73000, 2990), (727000, 2180000, 182000, 3850), (2180000, 7267000, 363000, 3850),
        (7267000, 72673000, 727000, 7560), (72673000, 363364000, 7267000, 7560) ]
    deckel := 363364000 }

/-- § 19 Abs 2: dieselben Verträge bei land- oder forstwirtschaftlichen Liegenschaften. -/
def t19_2 : Stufentarif :=
  { grund := [(7000, 550), (15000, 1080)]
    rahmen :=
      [ (15000, 109000, 7000, 450), (109000, 218000, 18000, 990), (218000, 436000, 36000, 1290),
        (436000, 727000, 73000, 1510), (727000, 2180000, 182000, 3850), (2180000, 7267000, 363000, 3850),
        (7267000, 72673000, 727000, 7560), (72673000, 363364000, 7267000, 7560) ]
    deckel := 363364000 }

/-- § 20 Abs 1: Wertsicherung, Stundung, umfangreiche Vollmachten, Anweisungen, grundbücherliche Zustimmungen und
andere einseitige Erklärungen. -/
def t20_1 : Stufentarif :=
  { grund := [(7000, 450), (15000, 860)]
    rahmen :=
      [ (15000, 109000, 7000, 360), (109000, 218000, 18000, 780), (218000, 436000, 36000, 1020),
        (436000, 727000, 73000, 1210), (727000, 2180000, 182000, 1550), (2180000, 7267000, 363000, 3070),
        (7267000, 36336000, 1817000, 3070), (36336000, 72673000, 3634000, 3070) ]
    deckel := 72673000 }

/-- § 20 Abs 2 (Z 7: 10,20 Euro, Z 8: 20,60 Euro, siehe Lesart im Kopf). -/
def t20_2 : Stufentarif :=
  { grund := [(7000, 360), (15000, 690)]
    rahmen :=
      [ (15000, 109000, 7000, 280), (109000, 218000, 18000, 620), (218000, 436000, 36000, 780),
        (436000, 727000, 73000, 860), (727000, 2180000, 182000, 1020), (2180000, 7267000, 363000, 2060),
        (7267000, 36336000, 1817000, 2060), (36336000, 72673000, 3634000, 2060) ]
    deckel := 72673000 }

/-- § 20 Abs 2 nach den Marken des RIS gelesen: Z 7 ohne Anpassung (6,50 Euro), Z 8 mit 10,20 Euro. -/
def t20_2_marken : Stufentarif :=
  { t20_2 with rahmen :=
      [ (15000, 109000, 7000, 280), (109000, 218000, 18000, 620), (218000, 436000, 36000, 780),
        (436000, 727000, 73000, 860), (727000, 2180000, 182000, 650), (2180000, 7267000, 363000, 1020),
        (7267000, 36336000, 1817000, 2060), (36336000, 72673000, 3634000, 2060) ] }

/-- § 23 Abs 1: Proteste über Wechsel, Schecks und andere Urkunden. -/
def t23 : Stufentarif :=
  { grund := [(15000, 670)]
    rahmen :=
      [ (15000, 344000, 7000, 340), (344000, 363000, 19000, 340), (363000, 706000, 7000, 200),
        (706000, 727000, 21000, 200), (727000, 3634000, 7000, 130) ]
    deckel := 3634000 }

/-- § 24 Abs 1: Verwahrung von Geld, Sparbüchern, Wertpapieren und Wertsachen (die ersten zwölf Monate). -/
def t24 : Stufentarif :=
  { grund := [(7000, 240), (15000, 390)]
    rahmen :=
      [ (15000, 109000, 7000, 190), (109000, 218000, 18000, 360), (218000, 436000, 36000, 760),
        (436000, 727000, 73000, 990), (727000, 2180000, 182000, 2570), (2180000, 7267000, 363000, 5110) ]
    deckel := 7267000 }

/-- § 25 Abs 1: Beglaubigung einer Unterschrift (auch Lebenszeugnisse, Abs 3). -/
def t25 : Stufentarif :=
  { grund := [(36000, 280), (73000, 360), (363000, 690)]
    rahmen :=
      [ (363000, 4360000, 363000, 360), (4360000, 7267000, 1453000, 360), (7267000, 72673000, 7267000, 1370) ]
    deckel := 72673000 }

/-- § 22: einfache Vollmachten und Quittungen; `none` heißt ‚der Wert ist nicht bestimmbar‘ (Z 2). -/
def t22 : Option Nat → Nat
  | none => 320
  | some b =>
    if b ≤ 36000 then 240 else if b ≤ 73000 then 320 else if b ≤ 218000 then 360
    else if b ≤ 363000 then 520 else if b ≤ 727000 then 750 else 1020

/-! ## Gebühr am Tag der Tätigkeit -/

/-- Die Beträge gelten erst für Tätigkeiten ab dem 1. Mai 2023; davor `none`. -/
def abStichtag (bewirkt : Datum) (betrag : Nat) : Option Nat :=
  if geltend bewirkt then some betrag else none

/-- Die Gebühr eines Stufentarifs für eine am Tag `bewirkt` bewirkte Tätigkeit. -/
def gebuehr (t : Stufentarif) (bewirkt : Datum) (b : Nat) : Option Nat :=
  abStichtag bewirkt (t.betrag b)

/-- § 25 Abs 1 Z 2: Ist der Wert nicht bestimmbar, sind es 3,60 Euro; sonst der Stufentarif. -/
def beglaubigung (bewirkt : Datum) : Option Nat → Option Nat
  | none => abStichtag bewirkt 360
  | some b => gebuehr t25 bewirkt b

/-- § 25 Abs 2: `n` gleichzeitig auf einem Schriftstück zu beglaubigende Unterschriften mehrerer Personen: die erste
voll, jede weitere halb; die Summe nach § 11 aufgerundet. Ohne Unterschrift keine Gebühr. -/
def beglaubigungMehrere (gebuehrJe n : Nat) : Nat :=
  if n = 0 then 0 else aufrunden10 (gebuehrJe + (n - 1) * gebuehrJe / 2)

/-- Gegenlesart an der Deckelung: Die letzte offene Stufe ist kein umgrenzter Rahmen, jeder angefangene Schritt zählt. -/
def Stufentarif.betragWeit (t : Stufentarif) (b : Nat) : Nat :=
  let b' := min b t.deckel
  match t.rahmen.getLast? with
  | none => t.betrag b
  | some (u, o, s, x) => t.betrag b - zuschlag b' (u, o, s, x) + schritte b' u o s * x

/-! ## § 20a: freiwillige Feilbietung -/

/-- § 20a Abs 1 Z 1 bis 14, ohne den Höchstbetrag: Stufentarif ohne Deckelung der Grundlage. -/
def t20a : Stufentarif :=
  { grund := [(7000, 860), (11000, 1290), (15000, 1710)]
    rahmen :=
      [ (15000, 109000, 7000, 650), (109000, 218000, 18000, 1120), (218000, 436000, 36000, 1710),
        (436000, 509000, 73000, 2270), (509000, 581000, 72000, 10110), (581000, 727000, 73000, 2840),
        (727000, 3634000, 182000, 3530), (3634000, 5087000, 363000, 2930), (5087000, 7267000, 363000, 2720),
        (7267000, 36336000, 727000, 2770) ]
    deckel := 36336000 }

/-- Höchstbetrag des § 20a Abs 1 Z 14: 12 878,20 Euro (Anm. 21). -/
def hoechstFeilbietung : Nat := 1287820

/-- Rahmen der letzten offenen Stufe (Z 14): über 363 360 Euro je angefangene weitere 7 270 Euro um 28,40 Euro. -/
def z14 (b : Nat) : Nat := (b - 36336000 + 727000 - 1) / 727000 * 2840

/-- § 20a Abs 1: Wertgebühr der freiwilligen Feilbietung, gedeckelt auf den Höchstbetrag. -/
def feilbietungAbs1 (b : Nat) : Nat :=
  min (t20a.betrag b + (if 36336000 < b then z14 b else 0)) hoechstFeilbietung

/-- § 20a Abs 2: bei hauptsächlich land- oder forstwirtschaftlichen Liegenschaften. -/
def t20a_2 : Stufentarif :=
  { grund := [(7000, 550), (11000, 810), (15000, 1080)]
    rahmen := [ (15000, 109000, 7000, 430), (109000, 218000, 18000, 860), (218000, 436000, 36000, 1330) ]
    deckel := 436000 }

/-- § 20a Abs 1 und 2: Z 1 bis 6 eigener Tarif, Z 7 bis 9 die Gebühr nach Abs 1 vermindert um einen festen Betrag. -/
def feilbietungAbs2 (b : Nat) : Nat :=
  if b ≤ 436000 then t20a_2.betrag b
  else if b ≤ 509000 then feilbietungAbs1 b - 6390
  else if b ≤ 109009000 then feilbietungAbs1 b - 7990
  else feilbietungAbs1 b - 15960

/-- § 20a am Tag der Tätigkeit; `landUndForst` = „Betrifft jedoch die Tätigkeit hauptsächlich Liegenschaften, die der
Land- oder Forstwirtschaft gewidmet sind“. -/
def feilbietung (bewirkt : Datum) (landUndForst : Bool) (b : Nat) : Option Nat :=
  abStichtag bewirkt (if landUndForst then feilbietungAbs2 b else feilbietungAbs1 b)

/-! ## § 21 und § 20a Abs 3 Satz 2: grundbücherliche Durchführung -/

/-- Anteil an der Entlohnung „für diese anderen Tätigkeiten“: bis 7 270 Euro Bemessungsgrundlage zwei Drittel,
darüber die Hälfte, nach § 11 aufgerundet. Nur für die grundbücherliche Durchführung bei Geschäften nach den §§ 18
Abs 2, 19 Abs 2 oder 20 Abs 2 (§ 21) und bei der Feilbietung (§ 20a Abs 3); der Aufrufer prüft das. -/
def durchfuehrung (b entlohnung : Nat) : Nat :=
  if b ≤ 727000 then aufrunden10 (entlohnung * 2 / 3 + (if entlohnung * 2 % 3 = 0 then 0 else 1))
  else aufrunden10 ((entlohnung + 1) / 2)

/-- § 21 Satz 2: Werden sämtliche Urkunden im elektronischen Rechtsverkehr übermittelt, kommen 9,10 Euro dazu. *Lesart:* Die
Erhöhung steht nur in § 21; § 20a Abs 3 nennt sie für die Feilbietung nicht und verweist nicht darauf, darum nimmt der
Aufrufer dort `durchfuehrung`. -/
def durchfuehrungMitErv (bewirkt : Datum) (b entlohnung : Nat) (alleImErv : Bool) : Option Nat :=
  abStichtag bewirkt (durchfuehrung b entlohnung + (if alleImErv then 910 else 0))

/-! ## § 23 Abs 2 und § 24 Abs 2, Abs 3 -/

/-- § 23 Abs 2: weitere Vorlegung oder Nachfrage bei der Meldebehörde: Zeitgebühr, je halbe Stunde höchstens die
Wertgebühr. -/
def weitereVorlegung (bewirkt : Datum) (wertgebuehr minuten : Nat) : Option Nat :=
  abStichtag bewirkt ((minuten + 29) / 30 * min 1290 wertgebuehr)

/-- § 24 Abs 2: Gebühr der Verwahrung nach Abs 1 für die ersten zwölf Monate und ein Zwölftel je angefangenem
weiteren Monat; `monate` zählt die angefangenen Monate der Verwahrung. -/
def verwahrung (grund monate : Nat) : Nat :=
  aufrunden10 (grund + (grund * (monate - 12) + 11) / 12)

/-- § 24 Abs 3: Für Wechsel, Schecks und andere Urkunden, die zur Erhebung eines Protestes übernommen werden, ist
außer der Protestgebühr keine Gebühr nach Abs 1 zu entrichten. -/
def verwahrungsgebuehr (zumProtest : Bool) (bewirkt : Datum) (b monate : Nat) : Option Nat :=
  abStichtag bewirkt (if zumProtest then 0 else verwahrung (t24.betrag b) monate)

/-! ## Beispiele an den Grenzen -/

/-- § 18 Abs 2: 1 500 Euro. 150 bis 1 090 Euro: 13 Schritte (Rest 30 Euro unter der halben Stufe), dann drei Schritte
zu 180 Euro. -/
example : t18_2.betrag 150000 = 1510 + 13 * 550 + 3 * 1290 := by decide

/-- § 19 Abs 1: Stufengrenzen 70, 70,01, 150, 150,01 Euro. -/
example : t19_1.betrag 7000 = 670 ∧ t19_1.betrag 7001 = 1290 ∧ t19_1.betrag 15000 = 1290 ∧
    t19_1.betrag 15001 = 1790 := by decide

/-- § 19 Abs 1 Z 9 und Z 10: die letzten Stufen und die Deckelung bei 3 633 640 Euro. -/
example : t19_1.betrag 363364000 = t19_1.betrag 999999999 := by decide

/-- § 20 Abs 1: 1 000 Euro, etwa eine Löschungserklärung: 8,60 Euro plus 13 Schritte zu 3,60 Euro. -/
example : t20_1.betrag 100000 = 860 + 13 * 360 := by decide

/-- § 23 Abs 1: bis 150 Euro 6,70 Euro, darüber je angefangene 70 Euro 3,40 Euro; die einmaligen Rahmen zählen
genau einmal. -/
example : t23.betrag 15000 = 670 ∧ t23.betrag 15001 = 1010 ∧
    t23.betrag 344001 = t23.betrag 344000 + 340 ∧ t23.betrag 706001 = t23.betrag 706000 + 200 := by decide

/-- § 24 Abs 1: bis 70 Euro 2,40 Euro, bis 150 Euro 3,90 Euro, Deckelung bei 72 670 Euro. -/
example : t24.betrag 7000 = 240 ∧ t24.betrag 7001 = 390 ∧ t24.betrag 7267000 = t24.betrag 100000000 := by decide

/-- § 22: die Grenzen und der nicht bestimmbare Wert. -/
example : t22 (some 36000) = 240 ∧ t22 (some 36001) = 320 ∧ t22 (some 73000) = 320 ∧ t22 (some 73001) = 360 ∧
    t22 (some 218001) = 520 ∧ t22 (some 363001) = 750 ∧ t22 (some 727001) = 1020 ∧ t22 none = 320 := by decide

/-- § 25 Abs 1: die drei festen Stufen, danach je angefangene 3 630 Euro. -/
example : t25.betrag 36000 = 280 ∧ t25.betrag 36001 = 360 ∧ t25.betrag 73001 = 690 ∧
    t25.betrag 363001 = 690 + 360 ∧ beglaubigung ⟨2024, 1, 1⟩ none = some 360 := by decide

/-- § 25 Abs 2: drei Unterschriften zu je 6,90 Euro: 6,90 plus zweimal 3,45 Euro, also 13,80 Euro. -/
example : beglaubigungMehrere 690 3 = 1380 ∧ beglaubigungMehrere 690 1 = 690 ∧ beglaubigungMehrere 690 0 = 0 := by
  decide

/-- § 20a Abs 1: der Höchstbetrag greift bei sehr großen Werten; Abs 2 zieht an den Grenzen feste Beträge ab. -/
example : feilbietungAbs1 100000000000 = hoechstFeilbietung ∧
    feilbietungAbs2 436000 = t20a_2.betrag 436000 ∧ feilbietungAbs2 436001 = feilbietungAbs1 436001 - 6390 ∧
    feilbietungAbs2 509001 = feilbietungAbs1 509001 - 7990 ∧
    feilbietungAbs2 109009001 = feilbietungAbs1 109009001 - 15960 := by decide

/-- § 20a Abs 1 Z 7 und Z 8: einmalige Zuschläge zwischen 4 360 und 5 810 Euro. -/
example : feilbietungAbs1 436001 = feilbietungAbs1 436000 + 2270 ∧
    feilbietungAbs1 509001 = feilbietungAbs1 509000 + 10110 := by decide

/-- § 21: 7 270 Euro zwei Drittel, 7 270,01 Euro die Hälfte; mit dem elektronischen Zuschlag. -/
example : durchfuehrung 727000 30000 = 20000 ∧ durchfuehrung 727001 30000 = 15000 ∧
    durchfuehrungMitErv ⟨2024, 1, 1⟩ 727001 30000 true = some 15910 ∧
    durchfuehrungMitErv ⟨2023, 4, 30⟩ 727001 30000 true = none := by decide

/-- § 23 Abs 2: 31 Minuten sind zwei halbe Stunden; die Wertgebühr deckelt je halbe Stunde. -/
example : weitereVorlegung ⟨2024, 1, 1⟩ 670 31 = some 1340 ∧ weitereVorlegung ⟨2024, 1, 1⟩ 3000 31 = some 2580 ∧
    weitereVorlegung ⟨2024, 1, 1⟩ 3000 30 = some 1290 ∧ weitereVorlegung ⟨2023, 4, 30⟩ 670 31 = none := by
  decide

/-- § 24 Abs 2: zwölf Monate die einfache Gebühr, im 13. Monat ein Zwölftel dazu, aufgerundet. -/
example : verwahrung 2400 12 = 2400 ∧ verwahrung 2400 13 = 2600 ∧ verwahrung 2400 24 = 4800 := by decide

/-- § 24 Abs 3 und der Stichtag. -/
example : verwahrungsgebuehr true ⟨2024, 1, 1⟩ 100000 1 = some 0 ∧
    verwahrungsgebuehr false ⟨2023, 4, 30⟩ 100000 1 = none ∧
    gebuehr t19_1 ⟨2023, 4, 30⟩ 100000 = none ∧ gebuehr t19_1 ⟨2023, 5, 1⟩ 100000 ≠ none := by decide

/-- Rundung je Teilbetrag statt je Summe: 13,90 statt 13,80 Euro und 4,70 statt 4,60 Euro. -/
example : 690 + 2 * aufrunden10 345 = 1390 ∧ beglaubigungMehrere 690 3 = 1380 ∧
    390 + 2 * aufrunden10 33 = 470 ∧ verwahrung 390 14 = 460 := by decide

/-! ## Sätze -/

/-- § 17a an der Deckelung der §§ 24 und 25: Die Gegenlesart ergibt 51,10 bzw. 13,70 Euro mehr. -/
theorem lesarten_deckelung_24_25 :
    t24.betragWeit 7267000 = t24.betrag 7267000 + 5110 ∧ t25.betragWeit 72673000 = t25.betrag 72673000 + 1370 := by
  decide

/-- Jeder transkribierte Betrag ist der Betrag 2010 mit 30 vH Zuschlag, auf volle 10 Cent aufgerundet (BGBl. II
Nr. 132/2023 § 1 Abs 1, § 35 NTG). Paare (2010, 2023) der Anmerkungen der §§ 18 Abs 2, 19, 20, 20a, 22 bis 25. -/
def zuschlagsPaare : List (Nat × Nat) :=
  [ (580, 760), (1160, 1510), (420, 550), (990, 1290), (1490, 1940), (1970, 2570), (4840, 6300), (5810, 7560),
    (11620, 15110), (510, 670), (990, 1290), (380, 500), (1080, 1410), (2300, 2990), (2960, 3850), (830, 1080),
    (340, 450), (760, 990), (1160, 1510), (340, 450), (660, 860), (270, 360), (600, 780), (780, 1020),
    (930, 1210), (1190, 1550), (2360, 3070), (530, 690), (210, 280), (470, 620), (1580, 2060),
    (660, 860), (1310, 1710), (500, 650), (860, 1120), (1740, 2270), (7770, 10110), (2180, 2840), (2710, 3530),
    (2250, 2930), (2090, 2720), (2130, 2770), (420, 550), (620, 810), (830, 1080), (330, 430), (1020, 1330),
    (4910, 6390), (6140, 7990), (12270, 15960), (180, 240), (240, 320), (270, 360), (400, 520), (570, 750),
    (780, 1020), (510, 670), (260, 340), (150, 200), (100, 130), (300, 390), (140, 190), (270, 360),
    (580, 760), (760, 990), (1970, 2570), (3930, 5110), (210, 280), (270, 360), (530, 690), (1050, 1370) ]

theorem zuschlag_2023_stimmt :
    zuschlagsPaare.all (fun p => aufrunden10 ((p.1 * 13 + 9) / 10) == p.2) = true := by decide

/-- Jeder Betrag in den Tarifen dieses Moduls steht als 2023-Betrag in den nachgerechneten Paaren (ein
Tippfehler in einer Tabelle fiele hier auf, solange er nicht zufällig ein anderer Betrag der Liste ist). -/
theorem tabellenbetraege_belegt :
    ([t18_2, t19_1, t19_2, t20_1, t20_2, t23, t24, t25, t20a, t20a_2].all fun t =>
      (t.grund.map (·.2) ++ t.rahmen.map (·.2.2.2)).all fun x => (zuschlagsPaare.map (·.2)).contains x) = true := by
  decide

/-- § 20a Abs 1 Z 14 am Ende: auf den Höchstbetrag 33 vH (9 682,80 Euro auf 12 878,20 Euro). -/
theorem hoechstbetrag_feilbietung_stimmt :
    aufrunden10 ((968280 * 133 + 99) / 100) = hoechstFeilbietung := by decide

/-- Der Höchstbetrag wird nie überschritten, für jede Bemessungsgrundlage. -/
theorem feilbietung_hoechstens (b : Nat) : feilbietungAbs1 b ≤ hoechstFeilbietung := by
  unfold feilbietungAbs1
  exact Nat.min_le_right _ _

example : feilbietungAbs1 10000000000 = hoechstFeilbietung := by decide

/-- Für Darlehen (§ 19 Abs 1) ist die Wertgebühr an den Prüfwerten niedriger als für ein zweiseitiges
Rechtsgeschäft (§ 18 Abs 1) gleicher Höhe; kein Satz für jede Höhe. -/
theorem kredit_guenstiger_als_kauf :
    [7000, 100000, 1000000, 10000000, 100000000, 363364000].all
      (fun b => decide (t19_1.betrag b < wertgebuehrBetrag b)) = true := by decide

/-- § 20 Abs 2 nach den Marken des RIS gelesen ergibt weniger als die Lesart des Modells: bei 10 000 Euro. -/
theorem lesart_20_abs_2 : t20_2_marken.betrag 1000000 < t20_2.betrag 1000000 := by decide

/-- § 23 Abs 2: Die Gebühr je weiterer Vorlegung übersteigt je angefangener halber Stunde nie die Wertgebühr. -/
theorem vorlegung_hoechstens (d : Datum) (w m c : Nat) (h : weitereVorlegung d w m = some c) :
    c ≤ (m + 29) / 30 * w := by
  unfold weitereVorlegung abStichtag at h
  split at h
  · cases h
    exact Nat.mul_le_mul_left _ (Nat.min_le_right _ _)
  · cases h

example : weitereVorlegung ⟨2024, 1, 1⟩ 100 61 = some 300 := by decide

/-- § 24 Abs 2: Die Verwahrungsgebühr sinkt nie mit der Dauer. -/
theorem verwahrung_monoton (g a b : Nat) (h : a ≤ b) : verwahrung g a ≤ verwahrung g b := by
  unfold verwahrung aufrunden10
  have : g * (a - 12) ≤ g * (b - 12) := Nat.mul_le_mul_left _ (by omega)
  have : (g * (a - 12) + 11) / 12 ≤ (g * (b - 12) + 11) / 12 := Nat.div_le_div_right (by omega)
  omega

example : verwahrung 2400 14 ≤ verwahrung 2400 15 := verwahrung_monoton 2400 14 15 (by decide)

end AustrianLawLean.NTG.Sondertarife
