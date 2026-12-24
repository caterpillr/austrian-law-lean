import AustrianLawLean.Grundlagen.Datum

/-!
# Blutsicherheit: Strafrahmen, Eskalation und Entziehung der Bewilligung (§§ 20, 22, 29 BSG 1999)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Blutsicherheitsgesetz 1999 (BSG 1999),
Gesetzesnummer 10011145, StF BGBl. I Nr. 44/1999. Die Titelliste (Abruf `P1`) nennt für § 20 das Datum 1. Jänner 2006 und
für § 22 das Datum 22. Jänner 2010. Frühere Fassungen dieser Paragraphen sind nicht gelesen; deshalb geben `entziehungZurZeit`
und `rahmenZurZeit` vor diesen Daten `none` zurück. Dokumentnummern (NOR) sind im Abruf nicht eindeutig den Paragraphen
zugeordnet; vor der Integration nachzutragen.

Zitate (RIS, geltende Fassung):
* **§ 20 Z 3 BSG 1999:** „der Inhaber der Betriebsbewilligung wegen Verletzung von Bestimmungen dieses Bundesgesetzes gemäß
  § 22 Abs. 1 innerhalb von fünf Jahren mindestens zweimal bestraft worden ist und die dabei verhängten Geldstrafen insgesamt
  einen Betrag von 7 260 Euro übersteigen“.
* **§ 20 Z 4 BSG 1999:** „der Inhaber der Betriebsbewilligung wegen schwerwiegender Verletzungen von Bestimmungen dieses
  Bundesgesetzes gemäß § 22 Abs. 2 innerhalb von fünf Jahren mindestens zweimal bestraft worden ist.“
* **§ 22 Abs 1 BSG 1999** (Schluss): „… ist mit Geldstrafe bis zu 7 270 Euro zu bestrafen.“
* **§ 22 Abs 2 BSG 1999** (Schluss): „… ist mit Geldstrafe bis zu 36 340 Euro zu bestrafen. Gleiches gilt, wenn aus einer Tat
  gemäß Abs. 1 eine schwerwiegende Gefahr für Leben oder Gesundheit einer Person entstanden oder der Täter bereits zweimal nach
  Abs. 1 bestraft worden ist.“
* **§ 29 Abs 1 BSG 1999:** „Dieses Bundesgesetz tritt mit 1. Jänner 1999 in Kraft. Dieses Bundesgesetz ist jedoch erst auf
  Sachverhalte anzuwenden, die sich nach dem 10. März 1999 verwirklichen.“
* **§ 29 Abs 2 BSG 1999:** „Mit 1. Jänner 2002 wird in § 22 Abs. 1 der Ausdruck „100 000 S“ durch den Ausdruck „7 270 Euro“
  und in § 22 Abs. 2 der Ausdruck „500 000 S“ durch den Ausdruck „36 340 Euro“ ersetzt.“
* **§ 29 Abs 5 BSG 1999:** „Bereits anhängige Verfahren nach den in Abs. 4 angeführten Bestimmungen sind nach der bis zum Ablauf
  des 31. Dezember 2005 in Geltung gestandenen Rechtslage fortzuführen.“ (Abs 4 betrifft § 20 in der Fassung 2005.)

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `Justiz` (Suchworte „Blutsicherheitsgesetz“): ein Treffer, OGH 4 Ob 183/20w, zu § 8 Abs 4
(Dateikopf von `BSG/Spende.lean`), nicht zu Strafen oder Entziehung. `Vwgh` und `Vfgh`: keine Treffer. Zu §§ 20 bis 22 gibt
es damit keine Rechtsprechung im Abruf. Die Anwendungen unten sind Anwendung des Wortlauts.

Lesart zu § 22 Abs 2 (Schluss): Der Satz steht am Ende des Abs 2, nennt aber ausdrücklich Taten „gemäß Abs. 1“. Das Modell
liest ihn so, dass eine Tat nach Abs 1 bei schwerwiegender Gefahr oder bei zweiter Vorstrafe nach Abs 1 den höheren Rahmen
des Abs 2 bekommt. Die Materialien sind nicht gelesen.

## Befunde

* Eine Tat nach § 22 Abs 1 bekommt den höheren Rahmen bei schwerwiegender Gefahr oder wenn der Täter schon zweimal nach Abs 1
  bestraft ist; eine erste Vorstrafe reicht nicht (`erste_vorstrafe_nicht_erhoeht`, `zweite_vorstrafe_erhoeht`,
  `gefahr_erhoeht`).
* Die Entziehung nach § 20 Z 3 verlangt zwei Strafen nach § 22 Abs 1 im Fünfjahresfenster und eine Summe über 7 260 Euro.
  Die Grenze ist genau: 726 000 Cent sind nicht genug, 726 001 Cent reichen (`entzug_z3_grenze`). § 20 Z 4 verlangt zwei
  schwere Strafen nach § 22 Abs 2 im Fenster, ohne Summe (`entziehungZ4`); `entziehungZurZeit` verbindet beide mit „oder“.
* § 22 Abs 1 nennt 7 270 Euro, § 20 Z 3 nennt 7 260 Euro. Der Wortlaut hat zwei Beträge. Das Modell führt beide wörtlich, ohne
  sie anzugleichen; ob das ein Fehler im Gesetz ist, ist nicht entschieden.
* § 29 Abs 1: Vor dem 11. März 1999 verwirklichte Sachverhalte fallen nicht unter dieses Gesetz (`anwendbar_grenze`).

## Geltungsbeginn

Gelesen: § 29 Abs 1 bis 8 (Inkrafttreten 1. Jänner 1999, Anwendung nur auf Sachverhalte nach dem 10. März 1999; Euro ab
1. Jänner 2002; Änderungen 2005, 2006, 2009, 2018, 2019; Abs 5 zu anhängigen Verfahren). Die Funktionen nehmen ein Datum als
`stichtag` (Tat- oder Entziehungsdatum). Vor den Titel-Daten 1. Jänner 2006 (§ 20) und 22. Jänner 2010 (§ 22) ist die
Fassung nicht gelesen: `entziehungZurZeit` und `rahmenZurZeit` geben `none`. Strafrahmen vor 2002 sind in Schilling
angegeben, nicht umgerechnet. Die Tatzeit im Verwaltungsstrafrecht ist eine allgemeine Regel, nicht gelesen.

## Nicht modelliert

* § 20 Z 1 und 2 (Wegfall einer Bewilligungsvoraussetzung, Mängelbeseitigung): nicht modelliert.
* § 22 Abs 1 und 2 Einzeltatbestände (Ziffern 1 bis 12): nur der Strafrahmen.
* § 22 Abs 3 (Versuch ist strafbar) und § 22a.
* § 29 Abs 5 (anhängige Verfahren nach der Rechtslage bis 2005): Verfahrensfrage, nicht als Eingabe modelliert.
* Lesart Fenster: Das Modell zählt die Strafen im Fünfjahresfenster bis zum Entziehungsdatum. Eine andere Lesart (Abstand
  zwischen den Strafen) ist nicht modelliert; der Wortlaut sagt dazu nichts.
* Materialien zu den Beträgen 7 260 und 7 270 Euro: nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BSG.Strafen

open AustrianLawLean.Grundlagen

/-- Ein Strafrahmen in der Währung, die für die Tat galt (§ 29 Abs 2: ab 1. Jänner 2002 Euro). -/
inductive Rahmen where
  /-- Höchstbetrag in Cent. -/
  | bisEuro (cent : Nat)
  /-- Höchstbetrag in Schilling (Tat vor dem 1. Jänner 2002). -/
  | bisSchilling (s : Nat)
  deriving DecidableEq, Repr

/-- Der 1. Jänner 2002 (§ 29 Abs 2). -/
def euroAb : Datum := { jahr := 2002, monat := 1, tag := 1 }

/-- Die Grenze des § 29 Abs 1: Anwendung nur auf Sachverhalte nach dem 10. März 1999. -/
def anwendbarNach : Datum := { jahr := 1999, monat := 3, tag := 10 }

/-- § 29 Abs 1 zweiter Satz: ein Sachverhalt, der sich nach dem 10. März 1999 verwirklicht, fällt unter das Gesetz. -/
def anwendbar (stichtag : Datum) : Bool := Datum.lt anwendbarNach stichtag

/-- Höchststrafe nach § 22 Abs 1 (7 270 Euro, § 29 Abs 2). Vor dem 1. Jänner 2002: 100 000 Schilling. -/
def rahmenAbs1 (stichtag : Datum) : Rahmen :=
  if Datum.le euroAb stichtag then .bisEuro 727000 else .bisSchilling 100000

/-- Höchststrafe nach § 22 Abs 2 (36 340 Euro, § 29 Abs 2). Vor dem 1. Jänner 2002: 500 000 Schilling. -/
def rahmenAbs2 (stichtag : Datum) : Rahmen :=
  if Datum.le euroAb stichtag then .bisEuro 3634000 else .bisSchilling 500000

/-- Der Strafrahmen für eine Tat nach § 22 Abs 1 (Lesart siehe Dateikopf): der Rahmen des Abs 2 bei schwerwiegender Gefahr
oder bei zweiter Vorstrafe nach Abs 1, sonst der des Abs 1. -/
def rahmenEskaliert (stichtag : Datum) (gefahr : Bool) (vorstrafenAbs1 : Nat) : Rahmen :=
  if gefahr || 2 ≤ vorstrafenAbs1 then rahmenAbs2 stichtag else rahmenAbs1 stichtag

/-- Der Strafrahmen ab dem 22. Jänner 2010 (Titelliste `P1` für § 22); vorher `none`. -/
def rahmenZurZeit (stichtag : Datum) (gefahr : Bool) (vorstrafenAbs1 : Nat) : Option Rahmen :=
  if Datum.le { jahr := 2010, monat := 1, tag := 22 } stichtag then some (rahmenEskaliert stichtag gefahr vorstrafenAbs1)
  else none

/-- Eine Verwaltungsstrafe mit Datum und Betrag in Cent. -/
structure Strafe where
  /-- Datum der Bestrafung. -/
  datum : Datum
  /-- Verhängte Geldstrafe in Cent. -/
  cent : Nat
  deriving DecidableEq, Repr

/-- Das Fünfjahresfenster des § 20 Z 3 und 4, gemessen am Entziehungsdatum. Annahme (Zählweise): eine Strafe zählt vom Tag
ihrer Verhängung bis einschließlich des Jahrestages; der Wortlaut sagt dazu nichts. -/
def imFenster (entziehung : Datum) (s : Strafe) : Bool :=
  Datum.le s.datum entziehung && Datum.le entziehung (s.datum.plusJahre 5)

/-- § 20 Z 3: mindestens zweimal nach § 22 Abs 1 im Fenster, die Geldstrafen zusammen über 7 260 Euro. -/
def entziehungZ3 (entziehung : Datum) (strafen : List Strafe) : Bool :=
  let fenster := strafen.filter (imFenster entziehung)
  2 ≤ fenster.length && 726000 < fenster.foldl (fun acc s => acc + s.cent) 0

/-- § 20 Z 4: mindestens zweimal nach § 22 Abs 2 im Fenster (ohne Summe). -/
def entziehungZ4 (entziehung : Datum) (schwere : List Strafe) : Bool :=
  2 ≤ (schwere.filter (imFenster entziehung)).length

/-- Die Entziehung nach § 20 (Z 3 oder Z 4) ab dem 1. Jänner 2006 (Titelliste `P1`); vorher `none`. -/
def entziehungZurZeit (entziehung : Datum) (abs1 : List Strafe) (abs2 : List Strafe) : Option Bool :=
  if Datum.le { jahr := 2006, monat := 1, tag := 1 } entziehung then
    some (entziehungZ3 entziehung abs1 || entziehungZ4 entziehung abs2)
  else none

/-! ## Sätze -/

/-- Eine Tat nach Abs 1 ohne Gefahr und mit einer Vorstrafe bekommt den Rahmen des Abs 1 (Lesart des Dateikopfs). -/
theorem erste_vorstrafe_nicht_erhoeht (stichtag : Datum) :
    rahmenEskaliert stichtag false 1 = rahmenAbs1 stichtag := by
  simp [rahmenEskaliert]

/-- Zwei Vorstrafen nach Abs 1 genügen für den höheren Rahmen. -/
theorem zweite_vorstrafe_erhoeht (stichtag : Datum) :
    rahmenEskaliert stichtag false 2 = rahmenAbs2 stichtag := by
  simp [rahmenEskaliert]

/-- Eine schwerwiegende Gefahr genügt ohne Vorstrafe für den höheren Rahmen. -/
theorem gefahr_erhoeht (stichtag : Datum) :
    rahmenEskaliert stichtag true 0 = rahmenAbs2 stichtag := by
  simp [rahmenEskaliert]

/-- Grenze der Anwendung: am 10. März 1999 verwirklicht gilt das Gesetz nicht, am 11. März 1999 schon. -/
theorem anwendbar_grenze :
    anwendbar { jahr := 1999, monat := 3, tag := 10 } = false ∧
    anwendbar { jahr := 1999, monat := 3, tag := 11 } = true := by
  decide

/-- Grenze der Währung: am 31. Dezember 2001 gilt noch Schilling, am 1. Jänner 2002 Euro (beide Rahmen). -/
theorem euro_grenze :
    rahmenAbs1 { jahr := 2001, monat := 12, tag := 31 } = .bisSchilling 100000 ∧
    rahmenAbs1 { jahr := 2002, monat := 1, tag := 1 } = .bisEuro 727000 ∧
    rahmenAbs2 { jahr := 2001, monat := 12, tag := 31 } = .bisSchilling 500000 ∧
    rahmenAbs2 { jahr := 2002, monat := 1, tag := 1 } = .bisEuro 3634000 := by
  decide

/-- Zeitgrenze des Strafrahmens: am 21. Jänner 2010 nicht festgestellt, am 22. Jänner 2010 der Rahmen des Abs 1. -/
theorem rahmen_zeitgrenze :
    rahmenZurZeit { jahr := 2010, monat := 1, tag := 21 } false 0 = none ∧
    rahmenZurZeit { jahr := 2010, monat := 1, tag := 22 } false 0 = some (.bisEuro 727000) := by
  decide

/-- Entziehung § 20 Z 3, Grenze der Summe: genau 7 260 Euro reichen nicht, 7 260,01 Euro reichen. -/
theorem entzug_z3_grenze :
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 363000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 363000⟩ ] = false ∧
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 363000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 363001⟩ ] = true := by
  decide

/-- Entziehung § 20 Z 3, Zahl der Strafen: eine Strafe allein genügt nicht, auch nicht über der Summe. -/
theorem entzug_z3_eine_strafe :
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 1000000⟩ ] = false := by
  decide

/-- Fenster, Außenrand: eine Strafe am 1. Juni 2005 zählt bei der Entziehung am 1. Juni 2010 (Jahrestag), am 2. Juni 2010 nicht mehr. -/
theorem entzug_fenster_grenze :
    imFenster { jahr := 2010, monat := 6, tag := 1 } ⟨{ jahr := 2005, monat := 6, tag := 1 }, 0⟩ = true ∧
    imFenster { jahr := 2010, monat := 6, tag := 2 } ⟨{ jahr := 2005, monat := 6, tag := 1 }, 0⟩ = false := by
  decide

/-- Fenster: eine Strafe von 2000 fällt nicht in das Fenster des Entziehungsdatums 2010. -/
theorem entzug_fenster :
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2000, monat := 1, tag := 1 }, 500000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 500000⟩ ] = false := by
  decide

/-- Entziehung § 20 Z 4: zwei schwere Strafen im Fenster genügen (Beispiel), ohne Summe. -/
example :
    entziehungZ4 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 0⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 0⟩ ] = true := by
  decide

/-- Die Entziehung vor dem 1. Jänner 2006 ist nicht festgestellt (Fassung nicht gelesen). -/
theorem entzug_vor_2006_offen :
    entziehungZurZeit { jahr := 2005, monat := 12, tag := 31 } [] [] = none := by
  decide

/-- Entziehung ab 2006: Z 4 allein genügt, auch ohne Z 3 (Oder-Verbindung). -/
theorem entzug_z4_allein :
    entziehungZurZeit { jahr := 2010, monat := 6, tag := 1 } []
        [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 0⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 0⟩ ] = some true := by
  decide

end AustrianLawLean.BSG.Strafen
