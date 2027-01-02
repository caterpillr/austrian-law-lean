import AustrianLawLean.VBG.LehramtAltEinreihung
import AustrianLawLean.VBG.Einstufung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragslehrpersonen im alten Lehramtsrecht, Schema I L: Monatsentgelt, Zulagen, Überstellung (§§ 90e bis 90g, 91h VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 90e (`NOR40274565`), § 90f (`NOR40206425`), § 90g (`NOR40160556`), § 91h (`NOR40172494`). Die Beträge gelten seit 1. Juli 2026; für den
1. Jänner 2027 liefert das RIS dieselben Dokumente. Personenkreis: Vertragslehrer des Bundes im Entlohnungsschema I L (alte Lehrämter), nicht
Beamte, Landes- oder Gemeindebedienstete.

Das Gehaltsgesetz ist hier noch nicht formalisiert: die Dienstzulagen der §§ 57 bis 60b GehG, die Zulage des § 58 Abs 6 GehG für L 2b 1 und
§ 58 Abs 7 GehG (Aliquotierung) sind Eingaben.

Zitate:
* **§ 90e Abs 2 Satz 1 VBG (Auszug):** „im Ausmaß der um 5 vH erhöhten Dienstzulagen bzw. Erzieherzulage oder Vertretungsabgeltung“
* **§ 90e Abs 11 Schlussteil VBG (Auszug):** „gebührt für die Dauer dieser Verwendung eine monatliche Dienstzulage, wenn sie eine vierjährige einschlägige Berufspraxis“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, Rechtssätze): `"VBG §90e"` 0 Treffer. §§ 90f, 90g, 91h, VwGH, VfGH und
Entscheidungstexte nicht abgefragt.

## Spannungen

### § 91h: Richtung des Unterschiedsbetrages
**Art:** Wortlaut
**Wortlaut:** Die Ergänzungszulage beträgt den „Unterschiedsbetrages“ zwischen zwei Entgelten; welches höher ist, sagt der Text nicht.
**Rechtsprechung:** keine gefunden (nicht abgefragt).
**Modell:** rechnet nur, wenn das Vergleichsentgelt höher ist als das Entgelt in l 2a 2; sonst offen.

## Befunde

* Das höchste Monatsentgelt der Lehrkräfte im alten Vertragsrecht (l ph) beträgt 8 987,6 € in der Stufe 18; die Stufe 19 gibt es nur in l 2b 1 und l 3 (`vbg_lalt_stufe19_nur_l2b1_l3`).

## Annahmen

* Beträge in Cent. Bei den um 5 vH erhöhten Zulagen nennt der Text keine Rundung: Abrunden und Aufrunden werden angegeben.
* Die Vorrückungsstufe ist Eingabe (§§ 19, 26 VBG).

## Nicht modelliert

* @nicht-modelliert p90e/abs2/satz2: Verweis auf § 60a Abs 1 Z 2 und Abs 5 GehG für die Erzieherzulage; das Gehaltsgesetz ist nicht formalisiert, die Zulage ist Eingabe.
* @nicht-modelliert p90e/abs2/satz3: Vorbehalt des § 17 VBG (Teilbeschäftigung und Dienstzulagen), dort nicht modelliert; Folge: die Aufrufenden rechnen ihn mit.
* @nicht-modelliert p90e/abs2/satz4: Welche Dienstzulagen § 21 VBG nicht kürzt, hängt an Bestimmungen des Gehaltsgesetzes, die nicht formalisiert sind; der Anteil bei Teilbeschäftigung bleibt Eingabe.
* @nicht-modelliert p90e/abs8/s1/satz2: Die Aliquotierung des § 58 Abs 7 GehG ist nicht formalisiert; Eingabe.
* @nicht-modelliert p90f/abs6/satz3: Anmerkung zum aufgehobenen Abs 7.
* @nicht-modelliert p90e/abs12: wie vor, für die Zulagen nach den Abs 5 bis 11.

## Mutation

436 Mutanten, 410 gültig, 409 getötet, 1 überlebt; 26 ungültig. Der Überlebende ist gleichwertig: in `zulageNachAbs2` sind die Reste von
`b · 105` modulo 100 Vielfache von 5, `+ 98` rundet also wie `+ 99`. `vbg_lalt_entgelt_l1_steigt` wird von keinem Mutanten gebrochen: er
hält eine Eigenschaft der Tabelle fest, die eine Änderung um einen Cent nicht verletzt; die Beträge selbst binden die Prüfsummen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 90e bis 90g, 91h VBG (Monatsentgelt I L, Dienstzulagen, Überstellung, Ergänzungszulage) | `vbg_lalt_stufe19_nur_l2b1_l3`, `vbg_lalt_entgelt_l1_steigt`

namespace AustrianLawLean.VBG.LehramtAltEntgelt

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)

/-! ## Monatsentgelt (§ 90e Abs 1) -/

/-- Die Tabelle des § 90e Abs 1 in Cent, je Gruppe nach Entlohnungsstufe 1 bis 19 (18 Werte für l ph bis l 2a 1, 19 für l 2b 1 und l 3). -/
def tabelle : LGruppe → List Nat
  | .lph => [368810, 376250, 406360, 436460, 466740, 496970, 527470, 558040, 588420, 619100, 649900, 680580, 711120, 744810, 787130, 827830, 868380, 898760]
  | .l1 => [347560, 358490, 373390, 398900, 425570, 451960, 477890, 504710, 531500, 556460, 582960, 609490, 636160, 662520, 690330, 715590, 728060, 765860]
  | .l2a2 => [316200, 325240, 333970, 345160, 364090, 385580, 408110, 432880, 457840, 483060, 508290, 533520, 558740, 583250, 606070, 630130, 654500, 671980]
  | .l2a1 => [296360, 304450, 312750, 323080, 339980, 357330, 375390, 395030, 414940, 435190, 455100, 475310, 495510, 515170, 533090, 552020, 571520, 585290]
  | .l2b1 => [268500, 272790, 277280, 281970, 292160, 305300, 318940, 332230, 345710, 359360, 376380, 394900, 413400, 431720, 448800, 465570, 483630, 500840, 504850]
  | .l3 => [244230, 247570, 250850, 254230, 258810, 265750, 274380, 283530, 293070, 303020, 313450, 323790, 334400, 346880, 361210, 375520, 389600, 403920, 411100]

/-- § 90e Abs 1: Monatsentgelt eines vollbeschäftigten Vertragslehrers I L in Cent; `none`: diese Stufe hat die Gruppe nicht.
    @key p90e/abs1 -/
def entgelt (g : LGruppe) (stufe : Nat) : Option Nat := if stufe = 0 then none else (tabelle g)[stufe - 1]?

/-- Befund: Die Stufe 19 gibt es nur in l 2b 1 und l 3. -/
theorem vbg_lalt_stufe19_nur_l2b1_l3 : entgelt .lph 19 = none ∧ entgelt .l1 19 = none ∧ entgelt .l2a2 19 = none ∧ entgelt .l2a1 19 = none ∧
    entgelt .l2b1 19 = some 504850 ∧ entgelt .l3 19 = some 411100 := by decide

/-- Befund: In l 1 steigt das Entgelt von Stufe zu Stufe. -/
theorem vbg_lalt_entgelt_l1_steigt : ((tabelle .l1).zip (tabelle .l1).tail).all (fun p => decide (p.1 < p.2)) = true := by decide

example : entgelt .lph 1 = some 368810 ∧ entgelt .lph 2 = some 376250 ∧ entgelt .lph 18 = some 898760 ∧ entgelt .l1 1 = some 347560 ∧
    entgelt .l1 2 = some 358490 ∧ entgelt .l1 10 = some 556460 ∧ entgelt .l2a2 1 = some 316200 ∧ entgelt .l2a2 18 = some 671980 ∧
    entgelt .l2a1 7 = some 375390 ∧ entgelt .l2a1 18 = some 585290 ∧ entgelt .l2b1 18 = some 500840 ∧ entgelt .l3 2 = some 247570 ∧
    entgelt .l3 15 = some 361210 ∧ entgelt .lph 0 = none ∧ (tabelle .lph).length = 18 ∧ (tabelle .l2b1).length = 19 := by decide
example : entgelt .lph 7 = some 527470 ∧ entgelt .lph 12 = some 680580 ∧ entgelt .lph 16 = some 827830 ∧ entgelt .l1 14 = some 662520 ∧
    entgelt .l1 17 = some 728060 ∧ entgelt .l2a2 13 = some 558740 ∧ entgelt .l2a1 12 = some 475310 ∧ entgelt .l2b1 11 = some 376380 ∧
    entgelt .l3 9 = some 293070 := by decide

-- Prüfsummen je Spalte: jede Änderung eines einzelnen Betrags fällt auf.
example : (tabelle .lph).sum = 11013130 ∧ (tabelle .l1).sum = 9817400 ∧ (tabelle .l2a2).sum = 8598610 ∧
    (tabelle .l2a1).sum = 7737510 ∧ (tabelle .l2b1).sum = 7074330 ∧ (tabelle .l3).sum = 5935310 := by decide

/-- § 90e Abs 3 Satz 1: Vertragslehrer an land- und forstwirtschaftlichen Lehranstalten, dauernd aufgenommen, aber nur während eines Teils des
    Schuljahres unterrichtend oder mit wechselndem Ausmaß, erhalten während der Unterrichtszeit das Entgelt nach dem durchschnittlichen
    Ausmaß (`anteilTeile` von `ganzeTeile`). Ab- und aufgerundet. @key p90e/abs3/satz1 -/
def entgeltNachDurchschnitt (entgeltVoll anteilTeile ganzeTeile : Nat) : Nat × Nat :=
  (entgeltVoll * anteilTeile / ganzeTeile, (entgeltVoll * anteilTeile + ganzeTeile - 1) / ganzeTeile)

/-- § 90e Abs 3 Satz 2: Während der Hauptferien je ein Zehntel der Summe der während der Unterrichtserteilung bezogenen Monatsentgelte.
    @key p90e/abs3/satz2 -/
def ferienEntgelt (summeUnterrichtszeit : Nat) : Nat × Nat := (summeUnterrichtszeit / 10, (summeUnterrichtszeit + 9) / 10)

example : entgeltNachDurchschnitt 347560 1 2 = (173780, 173780) ∧ entgeltNachDurchschnitt 347561 1 2 = (173780, 173781) ∧
    ferienEntgelt 3475600 = (347560, 347560) ∧ ferienEntgelt 3475601 = (347560, 347561) := by decide

example : entgeltNachDurchschnitt 347560 2 3 = (231706, 231707) := by decide

/-! ## Dienstzulagen (§ 90e Abs 2 und 4) -/

/-- § 90e Abs 2 Satz 1: Dienstzulagen, Vertretungsabgeltung und Erzieherzulage im um 5 vH erhöhten Ausmaß des Betrags, den vergleichbare
    beamtete Lehrpersonen nach den §§ 57 bis 60b GehG haben (`beamtenBetrag`). Nicht, wenn eine Dienstzulage nach den Abs 5 bis 11 gebührt
    (`sonderzulage`; dann `none`). Ab- und aufgerundet. @key p90e/abs2/satz1 -/
def zulageNachAbs2 (beamtenBetrag : Nat) (sonderzulage : Bool) : Option (Nat × Nat) :=
  if sonderzulage then none else some (beamtenBetrag * 105 / 100, (beamtenBetrag * 105 + 99) / 100)

example : zulageNachAbs2 10000 false = some (10500, 10500) ∧ zulageNachAbs2 10001 false = some (10501, 10502) ∧
    zulageNachAbs2 10000 true = none := by decide

/-- Die Vergütungen und Abgeltungen des Gehaltsgesetzes, die die §§ 90e Abs 4 und 90t aufzählen. -/
inductive Verguetungsart
  | klassenvorstand | kustodiat | schulpraktischOderMentoring | schulveranstaltung | abschlusspruefung | lernbegleitung | deutschfoerderklasse
  deriving DecidableEq, Repr

/-- § 90e Abs 4: Vergütungen der Vertragslehrer I L, bei Vorliegen der gesetzlichen Voraussetzungen (des GehG, Eingabe) gebühren alle sieben.
    Fehlen die Voraussetzungen, nein. @key p90e/abs4/satz1 @key p90e/abs4/z1 @key p90e/abs4/z2 @key p90e/abs4/z3 @key p90e/abs4/z4 @key p90e/abs4/z5 @key p90e/abs4/z6 @key p90e/abs4/z7 @key p90e/abs4/s1 -/
def verguetungIL (_art : Verguetungsart) (voraussetzungenGehG : Bool) : Bool := voraussetzungenGehG

example : verguetungIL .deutschfoerderklasse true = true ∧ verguetungIL .klassenvorstand false = false := by decide

/-! ## Dienstzulagen der Kindergärtnerinnen und Erzieher (§ 90e Abs 5 bis 11) -/

/-- Welche Prüfung nach § 90e Abs 5 Z 1: (a) Befähigungsprüfung, (b) Reife- und Befähigungsprüfung, sonst keine. -/
inductive Pruefung
  | keine | befaehigung | reifeUndBefaehigung
  deriving DecidableEq, Repr

/-- Welche Verwendung nach § 90e Abs 5 Z 2: (a) Didaktik und Praxis an Bildungsanstalten, (b) Übungskindergärtnerin, -horterzieherin oder
    Erzieher an Übungsheimen und -horten, (c) Sonderkindergärtnerin mit Sonderprüfung in der Betreuung behinderter Kinder, sonst keine. -/
inductive Verwendung5
  | didaktik | uebung | sonder | andere
  deriving DecidableEq, Repr

/-- § 90e Abs 5 bis 7: Höhe der Dienstzulage der l-2b-1-Kindergärtnerinnen, Horterzieherinnen und Erzieher als Prozent der im § 58 Abs 6
    GehG für L 2b 1 vorgesehenen Dienstzulage; `none`: die Zulage nach Abs 5 gebührt nicht (andere Gruppe, Prüfung oder Verwendung).
    `didaktikUndPraxis`: Zusatzprüfung aus Didaktik abgelegt und vierjährige einschlägige Berufs- oder Lehrpraxis.
    @key p90e/abs5/satz1 @key p90e/abs5/z1/lita @key p90e/abs5/z1/litb @key p90e/abs5/z2/satz1 @key p90e/abs5/z2/lita @key p90e/abs5/z2/litb @key p90e/abs5/z2/litc @key p90e/abs5/z2/s1 @key p90e/abs5/s1
    @key p90e/abs6/satz1 @key p90e/abs6/z1/satz1 @key p90e/abs6/z1/lita @key p90e/abs6/z1/litb @key p90e/abs6/z2 @key p90e/abs7 -/
def prozentL2b1 (g : LGruppe) (p : Pruefung) (v : Verwendung5) (didaktikUndPraxis : Bool) : Option Nat :=
  if g ≠ .l2b1 then none else
  match p, v with
  | .keine, _ => none
  | _, .andere => none
  | _, .sonder => some 400
  | .befaehigung, _ => some (if didaktikUndPraxis then 350 else 200)
  | .reifeUndBefaehigung, _ => some 400

/-- § 90e Abs 8: l-2b-1-Erzieher mit Befähigungsprüfung für Erzieher und Verwendung als Sondererzieher mit Prüfung für Sondererzieher:
    400 % der L-2b-1-Zulage. @key p90e/abs8/satz1 @key p90e/abs8/z1 @key p90e/abs8/z2 @key p90e/abs8/s1/satz1 -/
def prozentSondererzieherL2b1 (g : LGruppe) (erzieherPruefung sondererzieher : Bool) : Option Nat :=
  if g = .l2b1 && erzieherPruefung && sondererzieher then some 400 else none

/-- § 90e Abs 9 und 10: l-2a-1-Kindergärtnerinnen mit Prüfung (`reifePruefung`), Sonderprüfung und Verwendung als Sonderkindergärtnerin an
    den genannten Einrichtungen mit mindestens zwölf Wochenstunden ausbildender Tätigkeit (`verwendungA`, `ausbildendeStunden`) oder als
    Lehrer im Lehrgang für Inklusive Elementarpädagogik (`verwendungB`): 400 % mit Didaktik und vierjähriger Praxis, sonst 100 %.
    @key p90e/abs9/satz1 @key p90e/abs9/z1/lita @key p90e/abs9/z1/litb @key p90e/abs9/z2 @key p90e/abs9/z3/lita @key p90e/abs9/z3/litb @key p90e/abs9/z3/s1 @key p90e/abs9/s1
    @key p90e/abs10/satz1 @key p90e/abs10/z1 @key p90e/abs10/z2 -/
def prozentKindergaertnerinL2a1 (g : LGruppe) (reifePruefung sonderPruefung verwendungA : Bool) (ausbildendeStunden : Nat)
    (verwendungB didaktikUndPraxis : Bool) : Option Nat :=
  if g = .l2a1 && reifePruefung && sonderPruefung && ((verwendungA && decide (12 ≤ ausbildendeStunden)) || verwendungB) then
    some (if didaktikUndPraxis then 400 else 100)
  else none

/-- § 90e Abs 11: l-2a-1-Erzieher mit Reifeprüfung, Sondererzieherprüfung und Verwendung als Sondererzieher oder im Lehrgang: 50 % der
    L-2b-1-Zulage, aber nur mit vier Jahren einschlägiger Berufspraxis, davon zwei an Sonderhorten oder Sonderheimen (Monate).
    @key p90e/abs11/satz1 @key p90e/abs11/z1/lita @key p90e/abs11/z1/litb @key p90e/abs11/z2 @key p90e/abs11/z3/lita @key p90e/abs11/z3/litb @key p90e/abs11/z3/s1 @key p90e/abs11/s1/satz1 -/
def prozentErzieherL2a1 (g : LGruppe) (reifePruefung sondererzieherPruefung verwendung : Bool) (praxisMonate sonderPraxisMonate : Nat) : Option Nat :=
  if g = .l2a1 && reifePruefung && sondererzieherPruefung && verwendung && decide (48 ≤ praxisMonate) && decide (24 ≤ sonderPraxisMonate) then
    some 50 else none

/-- § 90e Abs 10 Schlussteil und Abs 11 Satz 2: Zulagenstufe nach dem Besoldungsdienstalter in Monaten (Stufe 2 ab 5 Jahren 6 Monaten,
    Stufe 3 ab 17 Jahren 6 Monaten). @key p90e/abs10/s1 @key p90e/abs11/s1/satz2 -/
def zulagenstufe (bdaMonate : Nat) : Nat := if 210 ≤ bdaMonate then 3 else if 66 ≤ bdaMonate then 2 else 1

/-- Befund: Die Zulagen der Abs 5 bis 11 sind Prozentsätze der Zulage des § 58 Abs 6 GehG (Eingabe), ab- und aufgerundet. -/
def zulageAusProzent (zulage58Abs6 prozent : Nat) : Nat × Nat := (zulage58Abs6 * prozent / 100, (zulage58Abs6 * prozent + 99) / 100)

example : prozentL2b1 .l2b1 .befaehigung .didaktik true = some 350 ∧ prozentL2b1 .l2b1 .befaehigung .uebung false = some 200 ∧
    prozentL2b1 .l2b1 .reifeUndBefaehigung .didaktik false = some 400 ∧ prozentL2b1 .l2b1 .befaehigung .sonder false = some 400 ∧
    prozentL2b1 .l2b1 .keine .didaktik true = none ∧ prozentL2b1 .l2b1 .befaehigung .andere true = none ∧
    prozentL2b1 .l2a1 .befaehigung .didaktik true = none ∧ prozentSondererzieherL2b1 .l2b1 true true = some 400 ∧
    prozentSondererzieherL2b1 .l2b1 true false = none ∧ prozentSondererzieherL2b1 .l2b1 false true = none ∧
    prozentSondererzieherL2b1 .l2a1 true true = none := by decide
example : prozentKindergaertnerinL2a1 .l2a1 true true true 12 false true = some 400 ∧
    prozentKindergaertnerinL2a1 .l2a1 true true true 12 false false = some 100 ∧ prozentKindergaertnerinL2a1 .l2a1 true true true 11 false true = none ∧
    prozentKindergaertnerinL2a1 .l2a1 true true false 0 true false = some 100 ∧ prozentKindergaertnerinL2a1 .l2a1 false true true 20 false true = none ∧
    prozentKindergaertnerinL2a1 .l2a1 true false true 20 false true = none ∧ prozentKindergaertnerinL2a1 .l2b1 true true true 20 false true = none ∧
    prozentKindergaertnerinL2a1 .l2a1 true true false 30 false true = none := by decide
example : prozentErzieherL2a1 .l2a1 true true true 48 24 = some 50 ∧ prozentErzieherL2a1 .l2a1 true true true 47 24 = none ∧
    prozentErzieherL2a1 .l2a1 true true true 48 23 = none ∧ prozentErzieherL2a1 .l2a1 false true true 48 24 = none ∧
    prozentErzieherL2a1 .l2a1 true false true 48 24 = none ∧ prozentErzieherL2a1 .l2a1 true true false 48 24 = none ∧
    prozentErzieherL2a1 .l2b1 true true true 60 30 = none := by decide
example : zulagenstufe 65 = 1 ∧ zulagenstufe 66 = 2 ∧ zulagenstufe 209 = 2 ∧ zulagenstufe 210 = 3 ∧
    zulageAusProzent 12345 350 = (43207, 43208) ∧ zulageAusProzent 10000 50 = (5000, 5000) := by decide

example : zulageAusProzent 101 1 = (1, 2) := by decide

/-! ## Überstellung (§ 90f) -/

/-- § 90f Abs 1: Beim Wechsel aus II L in ein anderes Schema wird das Besoldungsdienstalter wie bei einer Aufnahme in die neue Gruppe ermittelt
    (`neuAufnahme`, in Monaten). Wer nicht aus II L kommt: nach diesem Absatz nicht entschieden. @key p90f/abs1 -/
def besoldungsdienstalterNachUeberstellung (ausIIL : Bool) (neuAufnahme : Nat) : Option Nat := if ausIIL then some neuAufnahme else none

/-- § 90f Abs 2 und 3: Vergleichsbezug der Ergänzungszulage nach § 15a ist das Monatsentgelt, das in der II-L-Einstufung nach den Regeln für I L
    gebührt hätte (`alsWaereIL`). Wird beim Wechsel das Ausmaß herabgesetzt oder lag es über der I-L-Vollbeschäftigung
    (`gekuerztOderUeberhoben`), zählt das neue Ausmaß, höchstens das volle (Hundertstel der Vollbeschäftigung).
    @key p90f/abs2 @key p90f/abs3 -/
def vergleichsEntgelt (alsWaereIL : Nat) (gekuerztOderUeberhoben : Bool) (altHundertstel neuHundertstel : Nat) : Nat :=
  alsWaereIL * (min (if gekuerztOderUeberhoben then neuHundertstel else altHundertstel) 10000) / 10000

example : besoldungsdienstalterNachUeberstellung true 37 = some 37 ∧ besoldungsdienstalterNachUeberstellung false 37 = none ∧
    vergleichsEntgelt 300000 true 11000 5000 = 150000 ∧ vergleichsEntgelt 300000 false 8000 5000 = 240000 ∧
    vergleichsEntgelt 300000 true 11000 12000 = 300000 ∧ vergleichsEntgelt 300000 false 12000 5000 = 300000 := by decide

/-- § 90f Abs 4: Zusätzlicher Vorbildungsausgleich in Monaten bei der Überstellung von l 2a 2 oder l 2a 1 nach l 1: vier Jahre, wenn die
    Einreihungsvoraussetzung nur nach Anlage 1 Z 23.3 Abs 2 lit a oder Z 23.6 Abs 2 erfüllt wird oder Z 23.2 nur durch zwei Bachelorgrade
    (`nurDaDurch`), sonst zwei Jahre. Andere Überstellungen: nach diesem Absatz keiner (`none`).
    @key p90f/abs4/satz1 @key p90f/abs4/z1 @key p90f/abs4/z2 -/
def zusatzVorbildungsausgleich (von : LGruppe) (nach : LGruppe) (nurDaDurch : Bool) : Option Nat :=
  if (von = .l2a2 || von = .l2a1) && nach = .l1 then some (if nurDaDurch then 48 else 24) else none

/-- § 90f Abs 5: Bei der erstmaligen Einreihung in l 2a 2 oder der Überstellung dorthin gilt als Hochschulbildung nach Z 1.12a (für § 15),
    wer einen Bachelor of Education mit 180 ECTS, ein Akademiendiplom oder die Voraussetzungen der Z 24 erfüllt.
    @key p90f/abs5/satz1 @key p90f/abs5/z1 @key p90f/abs5/z2 @key p90f/abs5/z3 @key p90f/abs5/s1 -/
def giltAlsHochschulbildung112a (nach : LGruppe) (bachelorOfEducation180 akademieDiplom voraussetzungenZ24 : Bool) : Wertung :=
  if nach = .l2a2 && (bachelorOfEducation180 || akademieDiplom || voraussetzungenZ24) then .ja else .offen

/-- § 90f Abs 6: Vorbildungsausgleich in Monaten bei der Einreihung oder Überstellung in l 2a 1: keiner mit Anlage 1 Z 25.1 Abs 3 oder 4, sonst drei
    Jahre. Andere Zielgruppen: nicht nach diesem Absatz. @key p90f/abs6/satz1 @key p90f/abs6/satz2 -/
def vorbildungsausgleichL2a1 (nach : LGruppe) (z251Abs3oder4 : Bool) : Option Nat :=
  if nach = .l2a1 then some (if z251Abs3oder4 then 0 else 36) else none

example : zusatzVorbildungsausgleich .l2a2 .l1 true = some 48 ∧ zusatzVorbildungsausgleich .l2a1 .l1 false = some 24 ∧
    zusatzVorbildungsausgleich .l2b1 .l1 true = none ∧ zusatzVorbildungsausgleich .l2a2 .lph true = none ∧
    giltAlsHochschulbildung112a .l2a2 true false false = .ja ∧ giltAlsHochschulbildung112a .l2a2 false true false = .ja ∧
    giltAlsHochschulbildung112a .l2a2 false false true = .ja ∧ giltAlsHochschulbildung112a .l2a2 false false false = .offen ∧
    giltAlsHochschulbildung112a .l2a1 true false false = .offen ∧ vorbildungsausgleichL2a1 .l2a1 true = some 0 ∧
    vorbildungsausgleichL2a1 .l2a1 false = some 36 ∧ vorbildungsausgleichL2a1 .l2a2 false = none := by decide

/-! ## Volksschulen (§§ 90g, 91h) -/

/-- § 90g: § 64a GehG ist auf Lehrer und Religionslehrer an Volksschulen im Schema I L der Gruppe l 2a 2 anzuwenden (mit den entsprechenden
    Entlohnungsgruppen). @key p90g/t1 -/
def paragraph64aAnwendbar (volksschule : Bool) (g : LGruppe) (schemaIL : Bool) : Wertung :=
  if volksschule && schemaIL && g = .l2a2 then .ja else .offen

/-- § 91h Abs 1: Gebührt die Ergänzungszulage dem Grunde nach? l 2a 2 mit § 90g, außerhalb einer Volksschule auf einem l-2a-2-Arbeitsplatz,
    und in l 2a 1 bestünde eine Dienstzulage nach § 59 Abs 5 Z 1 oder § 60 Abs 1 Z 1 GehG (jeweils mit § 90e Abs 2).
    @key p91h/abs1/satz1 @key p91h/abs1/z1 @key p91h/abs1/z2 @key p91h/abs1/s1 -/
def ergaenzungDemGrunde (paragraph90g ausserhalbVolksschule platzL2a2 zulageL2a1Z1 zulageL2a1Z2 : Bool) : Bool :=
  paragraph90g && ausserhalbVolksschule && platzL2a2 && (zulageL2a1Z1 || zulageL2a1Z2)

/-- § 91h Abs 2: Höhe im Fall der Z 1: Unterschied zwischen dem Entgelt in l 2a 2 (`entgeltL2a2`) und jenem, das bei einer Überstellung nach
    l 2a 2 ohne § 90g gebührt hätte (`ohneP90g`). Nur, wenn das Vergleichsentgelt höher ist (siehe Spannungen), sonst offen (`none`).
    @key p91h/abs2 -/
def ergaenzungZ1 (entgeltL2a2 ohneP90g : Nat) : Option Nat := if entgeltL2a2 < ohneP90g then some (ohneP90g - entgeltL2a2) else none

/-- § 91h Abs 3: Höhe im Fall der Z 2: Unterschied zum Entgelt in l 2a 1 (`entgeltL2a1`) samt der Dienstzulage nach § 60 Abs 1 Z 1 GehG mit
    § 90e Abs 2 (`dienstzulage`). Nur, wenn diese Summe höher ist, sonst offen. @key p91h/abs3/satz1 @key p91h/abs3/z1 @key p91h/abs3/z2 -/
def ergaenzungZ2 (entgeltL2a2 entgeltL2a1 dienstzulage : Nat) : Option Nat :=
  if entgeltL2a2 < entgeltL2a1 + dienstzulage then some (entgeltL2a1 + dienstzulage - entgeltL2a2) else none

/-- § 91h Abs 4: Die Ergänzungszulage teilt im Übrigen das rechtliche Schicksal der Dienstzulage, die beim Verbleiben in l 2a 1 gebührt hätte:
    ein Anspruch auf sie (`dienstzulageBestuende`) besteht und fällt mit ihr. @key p91h/abs4 -/
def ergaenzungFaellt (dienstzulageBestuende : Bool) : Bool := !dienstzulageBestuende

example : paragraph64aAnwendbar true .l2a2 true = .ja ∧ paragraph64aAnwendbar true .l2a1 true = .offen ∧ paragraph64aAnwendbar false .l2a2 true = .offen ∧
    paragraph64aAnwendbar true .l2a2 false = .offen ∧ ergaenzungDemGrunde true true true true false = true ∧
    ergaenzungDemGrunde true true true false true = true ∧ ergaenzungDemGrunde true true true false false = false ∧
    ergaenzungDemGrunde false true true true true = false ∧ ergaenzungDemGrunde true false true true true = false ∧
    ergaenzungDemGrunde true true false true true = false ∧ ergaenzungZ1 300000 310000 = some 10000 ∧ ergaenzungZ1 300000 300000 = none ∧
    ergaenzungZ1 300000 290000 = none ∧ ergaenzungZ2 300000 295000 12000 = some 7000 ∧ ergaenzungZ2 300000 288000 12000 = none ∧
    ergaenzungFaellt true = false ∧ ergaenzungFaellt false = true := by decide

end AustrianLawLean.VBG.LehramtAltEntgelt
