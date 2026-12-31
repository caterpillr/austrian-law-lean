import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Bezügegesetz 1992, § 23a: Beitrag auf Ruhe- und Versorgungsbezüge nach den Grenzwerten 2024 bis 2027

@nicht-modelliert 10000706/p23a/abs1/satz2: Erhöhung durch die Landesregierung; das Modell verwendet die Werte der Verordnungen
@nicht-modelliert 10000706/p23a/abs1/satz3: Ermächtigung zur Rückwirkung, die Grenze steht in Satz 4
@nicht-modelliert 10000706/p23a/abs2: Welche Bezüge aus anderen Landesvorschriften erfasst sind, ist Eingabe des Aufrufers

Keine Rechtsauskunft. Siehe README.

Grundlage: Salzburger Bezügegesetz 1992, § 23a Abs 1 (`LSB40018689`, Fassung vom 30. 12. 2026): der Beitrag ‚in folgender Höhe‘
(Tabelle mit Stufen nach der Bemessungsgrundlage und dem Datum der erstmaligen Gebühren). Die Eurobeträge der Tabelle setzt die
Landesregierung durch Verordnung jährlich fest (‚Erhöhung der Grenzwerte gemäß § 23a Abs 1 … – 2026‘). Die Tabellen dieses Moduls
sind vier Verordnungen, je eine eigene Norm (jeweils § 1):

* 2024: `LSB40027654` (Gesetzesnummer 20001451, LGBl. Nr. 88/2023, 1. 1. bis 31. 12. 2024).
* 2025: `LSB40028680` (Gesetzesnummer 20001502, LGBl. Nr. 89/2024, 1. 1. bis 31. 12. 2025).
* 2026: `LSB40030108` (Gesetzesnummer 20001583, LGBl. Nr. 120/2025, 1. 1. bis 31. 12. 2026, aufgehoben durch LGBl. Nr. 145/2026).
* 2027: `LSB40032263` (Gesetzesnummer 20001628, LGBl. Nr. 145/2026, ab 1. 1. 2027, Ende im RIS nicht vermerkt).
* Die Verordnungen gelten je für ein Kalenderjahr: das Modell kennt nur die Tabellen 2024 bis 2027; ein Betrag aus 2028 hat keine Tabelle (`none`). Das ist eine Grenze des Modells, kein Befund des Gesetzes.
* § 23a Abs 1 Satz 3 des Gesetzes: die Eurobeträge werden jährlich zu Jahresanfang im Ausmaß der ASVG-Höchstbeitragsgrundlage
  erhöht; die Verordnung „kann auch rückwirkend in Kraft gesetzt werden“; der Zeitraum der Rückwirkung darf drei Monate nicht übersteigen. Ein Betrag für Jänner,
  dessen Verordnung erst später kam, ist deshalb nicht allein aus dem Jahr zu beurteilen (Annahme, nicht gerechnet).

Geltungsbereich (§ 23a Abs 1 Satz 1 und Abs 2): Ruhe- und Versorgungsbezüge nach diesem Gesetz oder nach früheren Bezügegesetzen des Landes
sowie Bezüge nach anderen landesrechtlichen Vorschriften, die auf sie verweisen. Andere Ruhebezüge sind hier nicht gerechnet.

Eingaben (Tatsachen, Pflichtfelder): die Bemessungsgrundlage in Cent (`b`), das Datum der erstmaligen Gebühren des
Ruhe- oder Versorgungsgenusses (`erstmals`). Die Bemessungsgrundlage ist eine Eingabe; das Modell rechnet sie nicht aus dem
Bezug (das regelt § 23a nicht selbst; siehe Nicht modelliert).

Die Stufen der Verordnung (2026, Tabelle in § 1): ‚unter 6.365,25 Euro‘ · ‚ab 6.365,26 bis 13.860,00 Euro‘ · ‚ab 13.860,01 bis
20.790,00 Euro‘ · ‚ab 20.790,01 Euro‘. Die Sätze: 7,8 % bzw. 8 % (erstmalige Gebühren bis 31. 12. 1998 bzw. ab 1. 1. 1999) für die
erste Stufe, 14,8 % bzw. 15 % für die zweite, 20 % für die dritte, 25 % für die vierte.

Befunde (Lesarten sind unten benannt):
* **Lücke im Cent.** Die erste Stufe endet ‚unter‘ einem Betrag, die zweite beginnt ‚ab‘ dem Betrag darüber um einen Cent. Dieselbe Lücke hat schon die Tabelle in § 23a Abs 1 des Gesetzes (‚unter 4.463,93‘, ‚ab 4.463,94‘). Der Betrag
  genau an der ersten Grenze (2026: 6.365,25 Euro, 2025: 5.924,37 Euro, 2024: 5.566,15 Euro, 2027: 6.806,13 Euro) steht in keiner Stufe.
  Das Modell gibt dort `none` (`sbgbg_luecke_2026`, `sbgbg_luecke_2027`). Ob ‚unter‘ hier ‚bis einschließlich‘ heißen soll,
  sagt die Verordnung nicht.
* **Sprung am Stufenwechsel, Lesart ‚ganze Bemessungsgrundlage‘** (`Lesart.ganzerBetrag`). Der Wortlaut ‚Beitragshöhe in % der Bemessungsgrundlage‘ spricht
  dafür, dass der Satz der Stufe für den ganzen Betrag gilt. Dann springt der Beitrag an der Grenze um mehr als 400 Euro
  (`sbgbg_sprung_2026`: bei 6.365,24 Euro 509,22 Euro, bei 6.365,26 Euro 954,79 Euro). Nach der anderen Lesart (`Lesart.staffel`: jeder Teil nach dem Satz
  seiner Stufe) sind es bei 6.365,26 Euro 509,22 Euro (`sbgbg_lesarten_unterschied`). Welche gilt, muss aus § 23a oder den
  Materialien kommen; nicht gelesen. Die Lesart ist Eingabe.

Rechtsprechung: im RIS nach ‚§ 23a Salzburger Bezügegesetz 1992‘ (Justiz, Vwgh) und nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh)
gesucht (30. 12. 2026): keine Treffer in den Rechtssätzen.

LGBl. Nr. 139/2026 ändert das Salzburger Bezügegesetz 1998, nicht das hier gerechnete Bezügegesetz 1992: ohne Wirkung auf
dieses Modul.

## Geltungsbeginn

Die Verordnungen gelten ab 1. Jänner des Jahres; die 2026er ist mit Ende 31. 12. 2026 aufgehoben, für 2027 ist im RIS kein Ende vermerkt. Gelesen sind
§ 23a Abs 1 in der Fassung vom 30. 12. 2026 (`LSB40018689`) und die Tabellen 2024 bis 2027. Für ein Datum vor 2024 oder nach 2027
gibt die Funktion `none`; die Verordnung für ein früheres Jahr ist nicht gelesen (Frist des Satzes 4: höchstens drei Monate Rückwirkung).

## Nicht modelliert

* Bemessungsgrundlage selbst (welche Bezüge, Sonderzahlungen, Bezugsfortzahlung zählen): Umschreibung in § 23a, nicht hier.
* Die Bezugsfortzahlung und § 23a Abs 2 (dieser erweitert Abs 1 auf Bezüge und Sonderzahlungen, die andere Landesvorschriften auf dieses Gesetz verweisen): nicht gerechnet, weil die Bemessungsgrundlage eine Eingabe bleibt.
* Rundung des Beitrags in Cent: das Gesetz regelt sie nicht; deshalb wird der Beitrag in Tausendstel-Cent ausgegeben.
-/
-- Modultabelle: § 23a Abs 1 Salzburger Bezügegesetz 1992, Grenzwerte 2024 bis 2027 (Beitrag auf Ruhebezüge) | `sbgbg_luecke_2026`, `sbgbg_sprung_2026`, `sbgbg_lesarten_unterschied`

namespace AustrianLawLean.SbgBezGrenz

open AustrianLawLean.Grundlagen

/-- Die Obergrenzen einer Jahrestabelle in Cent: Stufe 1 bis unter `g1` (der Betrag genau bei `g1` ist eine Lücke), Stufe 2 bis
`g2`, Stufe 3 bis `g3`, darüber Stufe 4. -/
structure Tabelle where
  /-- Kalenderjahr, für das die Verordnung gilt. -/
  jahr : Nat
  /-- Erste Grenze (Cent): ‚unter …‘. -/
  g1 : Nat
  /-- Zweite Grenze (Cent): ‚bis …‘ einschließlich. -/
  g2 : Nat
  /-- Dritte Grenze (Cent): ‚bis …‘ einschließlich. -/
  g3 : Nat
  deriving DecidableEq, Repr

/-- Verordnung 2024: 5.566,15 Euro, 12.120,00 Euro, 18.180,00 Euro. -/
def tab2024 : Tabelle := ⟨2024, 556615, 1212000, 1818000⟩

/-- Verordnung 2025: 5.924,37 Euro, 12.900,00 Euro, 19.350,00 Euro. -/
def tab2025 : Tabelle := ⟨2025, 592437, 1290000, 1935000⟩

/-- Verordnung 2026 (`LSB40030108`, aufgehoben mit Wirkung zum 31. 12. 2026): 6.365,25 Euro, 13.860,00 Euro, 20.790,00 Euro. -/
def tab2026 : Tabelle := ⟨2026, 636525, 1386000, 2079000⟩

/-- Verordnung 2027: 6.806,13 Euro, 14.820,00 Euro, 22.230,00 Euro. -/
def tab2027 : Tabelle := ⟨2027, 680613, 1482000, 2223000⟩

/-- Die Tabelle des Kalenderjahres `j`. `none`: nur 2024 bis 2027 sind gelesen. -/
def tabelleFuer (j : Nat) : Option Tabelle :=
  if j = 2024 then some tab2024
  else if j = 2025 then some tab2025
  else if j = 2026 then some tab2026
  else if j = 2027 then some tab2027
  else none

/-- Der Satz der Stufe, die der Betrag `b` (Cent) in der Tabelle `t` trifft, in Zehntel Prozent (78 = 7,8 %). Die erstmaligen
Gebühren vor dem 1. 1. 1999 haben die niedrigeren Sätze der ersten und der zweiten Stufe. `none` bei genau `g1` (Lücke).
    @key 20001451/p1 @key 20001502/p1 @key 20001583/p1 @key 20001628/p1 -/
def satzZehntel (t : Tabelle) (erstmals : Datum) (b : Nat) : Option Nat :=
  if b < t.g1 then some (if erstmals.lt ⟨1999, 1, 1⟩ then 78 else 80)
  else if b = t.g1 then none
  else if b ≤ t.g2 then some (if erstmals.lt ⟨1999, 1, 1⟩ then 148 else 150)
  else if b ≤ t.g3 then some 200
  else some 250

/-- Die zwei Lesarten der Tabelle oberhalb der ersten Grenze. -/
inductive Lesart where
  /-- Der Satz der Stufe gilt für die ganze Bemessungsgrundlage (Wortlaut ‚in % der Bemessungsgrundlage‘). -/
  | ganzerBetrag
  /-- Staffel: jeder Teil des Betrags bekommt den Satz seiner Stufe. -/
  | staffel
  deriving DecidableEq, Repr

/-- Beitrag in Tausendstel-Cent für die Bemessungsgrundlage `b` (Cent) in der Tabelle `t`, ohne Rundung. In der Staffel zählt der
Cent genau an der ersten Grenze zur ersten Stufe (Annahme). `none` bei genau `g1` (Lücke). -/
def beitragNachTabelle (l : Lesart) (t : Tabelle) (erstmals : Datum) (b : Nat) : Option Nat :=
  (satzZehntel t erstmals b).map fun s =>
    match l with
    | .ganzerBetrag => b * s
    | .staffel =>
      if b < t.g1 then b * s
      else
        let r1 := if erstmals.lt ⟨1999, 1, 1⟩ then 78 else 80
        let r2 := if erstmals.lt ⟨1999, 1, 1⟩ then 148 else 150
        t.g1 * r1 + (min b t.g2 - t.g1) * r2 + (min b t.g3 - t.g2) * 200 + (b - t.g3) * 250

/-- Beitrag vom Ruhe- oder Versorgungsbezug am Stichtag (Jahr der Verordnung) unter der Lesart `l`. Welche Lesart gilt, ist offen.
`none`: keine Tabelle für das Jahr oder Lücke.
    @key 10000706/p23a/abs1/satz1 -/
def beitragTausendstel (l : Lesart) (stichtag : Datum) (erstmals : Datum) (b : Nat) : Option Nat :=
  (tabelleFuer stichtag.jahr).bind fun t => beitragNachTabelle l t erstmals b

/-- § 23a Abs 1 Satz 1 letzter Teil: Für die Sonderzahlung gilt die Tabelle mit halbierten Beträgen. Gerechnet wird mit dem
doppelten Betrag gegen die unveränderten Grenzen (so bleibt alles in ganzen Cent); alle Grenzen sind ungerade Centbeträge, also
trifft kein Betrag die Lücke. Ergebnis in Tausendstel-Cent.
    @key 10000706/p23a/abs1/satz1 -/
def beitragSonderzahlungTausendstel (l : Lesart) (stichtag : Datum) (erstmals : Datum) (b : Nat) : Option Nat :=
  (beitragTausendstel l stichtag erstmals (2 * b)).map (· / 2)

/-- § 23a Abs 1 Satz 4: Der Zeitraum, um den die Verordnung rückwirkend in Kraft gesetzt wird, darf drei Monate nicht
übersteigen. `kundmachung`: Tag der Kundmachung, `wirksam`: Tag, ab dem sie gilt.
    @key 10000706/p23a/abs1/satz4 -/
def rueckwirkungZulaessig (kundmachung wirksam : Datum) : Bool := Datum.le kundmachung (Datum.plusMonate wirksam 3)

/-- Drei Monate zurück sind zulässig, ein Tag mehr nicht. -/
theorem sbgbg_rueckwirkung_drei_monate :
    rueckwirkungZulaessig ⟨2026, 4, 1⟩ ⟨2026, 1, 1⟩ = true ∧ rueckwirkungZulaessig ⟨2026, 4, 2⟩ ⟨2026, 1, 1⟩ = false := by
  decide

/-! ### Sätze und Beispiele -/

/-- Ausgewiesen: keine Tabelle für 2028 (nur das Gesetz und die Verordnungen bis 2027 sind gelesen). -/
theorem sbgbg_tabelle_2028 : tabelleFuer 2028 = none := by decide +kernel

/-- Lücke 2026: genau 6.365,25 Euro steht in keiner Stufe, 6.365,24 Euro in der ersten. -/
theorem sbgbg_luecke_2026 :
    satzZehntel tab2026 ⟨2000, 1, 1⟩ 636525 = none
    ∧ satzZehntel tab2026 ⟨2000, 1, 1⟩ 636524 = some 80 := by decide +kernel

/-- Lücke 2027 an derselben Stelle: genau 6.806,13 Euro. -/
theorem sbgbg_luecke_2027 :
    beitragTausendstel .ganzerBetrag ⟨2027, 6, 1⟩ ⟨2000, 1, 1⟩ 680613 = none := by decide +kernel

/-- Sprung 2026 bei der Lesart ‚ganze Bemessungsgrundlage‘: 509,22 Euro bis 6.365,24 Euro, 954,79 Euro ab 6.365,26 Euro. -/
theorem sbgbg_sprung_2026 :
    beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636524 = some 50921920
    ∧ beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636526 = some 95478900 := by decide +kernel

/-- Die Lesarten unterscheiden sich knapp über der ersten Grenze (2026, erstmals ab 1999): 954,79 Euro auf den ganzen Betrag,
509,22 Euro nach der Staffel; bei 10 000 Euro 1 500,00 gegen 1 054,43 Euro. Darunter sind beide gleich. -/
theorem sbgbg_lesarten_unterschied :
    beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636526 = some 95478900
    ∧ beitragTausendstel .staffel ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636526 = some 50922150
    ∧ beitragTausendstel .staffel ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 1000000 = some 105443250
    ∧ beitragTausendstel .staffel ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636524
        = beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636524
    ∧ beitragTausendstel .staffel ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636525 = none := by decide +kernel

/-- Staffel in allen vier Stufen, auch mit den niedrigeren Sätzen vor 1999. -/
theorem sbgbg_staffel_stufen :
    beitragTausendstel .staffel ⟨2026, 6, 1⟩ ⟨1998, 12, 31⟩ 3000000 = some 529421250
    ∧ beitragTausendstel .staffel ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 3000000 = some 532193250 := by decide +kernel

/-- Am 1. Jänner 1999 selbst gelten schon die höheren Sätze. -/
example : beitragTausendstel .staffel ⟨2026, 1, 1⟩ ⟨1999, 1, 1⟩ 3000000 =
    beitragTausendstel .staffel ⟨2026, 1, 1⟩ ⟨2005, 1, 1⟩ 3000000 := by decide

/-- Sonderzahlung: die halbierten Grenzen (2026: bis 3.182,62 Euro erste, ab 3.182,63 Euro zweite Stufe; keine Lücke). -/
theorem sbgbg_sonderzahlung_halbierte_grenzen :
    beitragSonderzahlungTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 318262 = some 25460960
    ∧ beitragSonderzahlungTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 318263 = some 47739450
    ∧ beitragSonderzahlungTausendstel .staffel ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 318263 = some 25461075 := by decide +kernel

/-- Der Sprung ist mehr als 400 Euro (Nicht-Leerheit der Befundaussage, Tausendstel-Cent). -/
theorem sbgbg_sprung_mehr_als_400 :
    (beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636526).getD 0
      - (beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2000, 1, 1⟩ 636524).getD 0 > 40000000 := by decide +kernel

/-- Erstmalige Gebühren vor dem 1. 1. 1999 (Grenze): am 31. 12. 1998 der niedrige Satz 7,8 %, am 1. 1. 1999 der Satz 8 %. -/
theorem sbgbg_erstmals_grenze :
    satzZehntel tab2026 ⟨1998, 12, 31⟩ 500000 = some 78
    ∧ satzZehntel tab2026 ⟨1999, 1, 1⟩ 500000 = some 80 := by decide +kernel

/-- Die vierte Stufe beginnt bei 20.790,01 Euro (Grenze 2026, beide Seiten). -/
theorem sbgbg_stufe_vier_grenze :
    satzZehntel tab2026 ⟨2000, 1, 1⟩ 2079000 = some 200
    ∧ satzZehntel tab2026 ⟨2000, 1, 1⟩ 2079001 = some 250 := by decide +kernel

/-- Ein Betrag in der zweiten Stufe (10.000 Euro, 2026, erstmals ab 1999): 15 % von 10.000 Euro sind 1.500 Euro. -/
theorem sbgbg_zweite_stufe_beispiel :
    beitragTausendstel .ganzerBetrag ⟨2026, 6, 1⟩ ⟨2005, 3, 1⟩ 1000000 = some 150000000 := by decide +kernel

/-- Für 2025 liegt 6.365,25 Euro schon in der zweiten Stufe (Grenze 5.924,37 Euro): 2026 ist an dieser Stelle eine Lücke. -/
theorem sbgbg_jahr_unterschied :
    satzZehntel tab2025 ⟨2000, 1, 1⟩ 636525 = some 150
    ∧ satzZehntel tab2026 ⟨2000, 1, 1⟩ 636525 = none := by decide +kernel

/-! Die Grenzen aller vier Jahre, je auf beiden Seiten. -/
example : satzZehntel tab2024 ⟨2000, 1, 1⟩ 556614 = some 80 := by decide +kernel
example : satzZehntel tab2024 ⟨2000, 1, 1⟩ 556615 = none := by decide +kernel
example : satzZehntel tab2024 ⟨2000, 1, 1⟩ 556616 = some 150 := by decide +kernel
example : satzZehntel tab2024 ⟨2000, 1, 1⟩ 1212000 = some 150 := by decide +kernel
example : satzZehntel tab2024 ⟨2000, 1, 1⟩ 1212001 = some 200 := by decide +kernel
example : satzZehntel tab2024 ⟨2000, 1, 1⟩ 1818000 = some 200 := by decide +kernel
example : satzZehntel tab2024 ⟨2000, 1, 1⟩ 1818001 = some 250 := by decide +kernel
example : satzZehntel tab2025 ⟨2000, 1, 1⟩ 592436 = some 80 := by decide +kernel
example : satzZehntel tab2025 ⟨2000, 1, 1⟩ 592437 = none := by decide +kernel
example : satzZehntel tab2025 ⟨2000, 1, 1⟩ 592438 = some 150 := by decide +kernel
example : satzZehntel tab2025 ⟨2000, 1, 1⟩ 1290000 = some 150 := by decide +kernel
example : satzZehntel tab2025 ⟨2000, 1, 1⟩ 1290001 = some 200 := by decide +kernel
example : satzZehntel tab2025 ⟨2000, 1, 1⟩ 1935000 = some 200 := by decide +kernel
example : satzZehntel tab2025 ⟨2000, 1, 1⟩ 1935001 = some 250 := by decide +kernel
example : satzZehntel tab2026 ⟨2000, 1, 1⟩ 636524 = some 80 := by decide +kernel
example : satzZehntel tab2026 ⟨2000, 1, 1⟩ 636525 = none := by decide +kernel
example : satzZehntel tab2026 ⟨2000, 1, 1⟩ 636526 = some 150 := by decide +kernel
example : satzZehntel tab2026 ⟨2000, 1, 1⟩ 1386000 = some 150 := by decide +kernel
example : satzZehntel tab2026 ⟨2000, 1, 1⟩ 1386001 = some 200 := by decide +kernel
example : satzZehntel tab2026 ⟨2000, 1, 1⟩ 2079000 = some 200 := by decide +kernel
example : satzZehntel tab2026 ⟨2000, 1, 1⟩ 2079001 = some 250 := by decide +kernel
example : satzZehntel tab2027 ⟨2000, 1, 1⟩ 680612 = some 80 := by decide +kernel
example : satzZehntel tab2027 ⟨2000, 1, 1⟩ 680613 = none := by decide +kernel
example : satzZehntel tab2027 ⟨2000, 1, 1⟩ 680614 = some 150 := by decide +kernel
example : satzZehntel tab2027 ⟨2000, 1, 1⟩ 1482000 = some 150 := by decide +kernel
example : satzZehntel tab2027 ⟨2000, 1, 1⟩ 1482001 = some 200 := by decide +kernel
example : satzZehntel tab2027 ⟨2000, 1, 1⟩ 2223000 = some 200 := by decide +kernel
example : satzZehntel tab2027 ⟨2000, 1, 1⟩ 2223001 = some 250 := by decide +kernel
/-- Erstmalige Gebühren vor 1999: 14,8 % in der zweiten Stufe. -/
example : satzZehntel tab2026 ⟨1998, 12, 31⟩ 1000000 = some 148 := by decide +kernel

end AustrianLawLean.SbgBezGrenz
