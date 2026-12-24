import AustrianLawLean.Grundlagen.Datum

/-!
# Gewebesicherheit: Strafrahmen, Eskalation und Entziehung (§§ 28 Abs 1 Z 3 und 4, 35 Abs 1 bis 3 GSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Gewebesicherheitsgesetz (GSG), Gesetzesnummer 20005698,
StF BGBl. I Nr. 49/2008. Die Titelliste (Abruf `P4`) nennt für § 28 das Datum 20. März 2008 und für § 35 das Datum
29. April 2017. Frühere Fassungen dieser Paragraphen sind nicht gelesen; `entziehungZurZeit` und `abs1ZurZeit`/`abs2ZurZeit`
geben vor diesen Daten `none`. Dokumentnummern (NOR): im Abruf (`P4`, `P5`) nicht den Paragraphen zugeordnet; vor der
Integration nachzutragen.

Zitate (RIS, geltende Fassung):
* **§ 35 Abs 1 GSG (Schluss):** „… begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung erfüllt, eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 7.270 Euro zu bestrafen.“
* **§ 35 Abs 2 GSG (Schluss):** „… ist mit Geldstrafe bis zu 36.340 Euro zu bestrafen. Gleiches gilt, wenn aus einer Tat gemäß
  Abs. 1 eine schwerwiegende Gefahr für Leben und Gesundheit einer Person entstanden oder der Täter bereits zweimal nach Abs. 1
  bestraft worden ist.“
* **§ 35 Abs 3 GSG (Schluss):** „… ist mit Geldstrafe bis zu 7.270 Euro zu bestrafen.“ (verantwortliche Person, Z 1 bis 4)
* **§ 28 Abs 1 Z 3 GSG:** „… der Inhaber eines Zertifikats bzw. einer Bewilligung wegen Verletzung von Bestimmungen dieses
  Bundesgesetzes gemäß § 35 Abs. 1 innerhalb von fünf Jahren mindestens dreimal bestraft worden ist, …“
* **§ 28 Abs 1 Z 4 GSG:** „… der Inhaber eines Zertifikats bzw. einer Bewilligung wegen Verletzungen von Bestimmungen dieses
  Bundesgesetzes gemäß § 35 Abs. 2 mindestens zweimal bestraft worden ist.“

## Rechtsprechung

Abfrage am 24. Dezember 2026 (`Justiz`, Suchworte „Gewebesicherheitsgesetz“): ein Treffer, OGH 6 Ob 230/23a, dort zum
Geltungsbereich (siehe `GSG/Spende.lean`), nicht zu §§ 28 und 35. `Vwgh` und `Vfgh`: keine Treffer. Zu den Strafen gibt es
damit keine Rechtsprechung im Abruf; die Anwendungen unten sind Anwendung des Wortlauts.

Lesart des Schlusssatzes von § 35 Abs 2: Der Satz steht am Ende des Abs 2, nennt aber „eine Tat gemäß Abs. 1“. Das Modell liest
ihn wie in `BSG/Strafen.lean`: Eine Tat nach Abs 1 bekommt den höheren Rahmen bei schwerwiegender Gefahr oder bei zweiter
Vorstrafe nach Abs 1.

## Befunde

* Die Entziehung nach § 28 Abs 1 Z 3 verlangt drei Strafen nach § 35 Abs 1 innerhalb von fünf Jahren, Z 4 nur zwei nach
  § 35 Abs 2 ohne Zeitgrenze im Wortlaut. Die Zählweise ist verschieden: Zwei schwere Strafen, die zehn Jahre auseinander
  liegen, genügen für Z 4 (`z4_ohne_frist`); drei leichte Strafen im Fenster genügen für Z 3 (`z3_drei_im_fenster`).
* Eine Tat nach Abs 1 bekommt den höheren Rahmen bei schwerwiegender Gefahr oder bei zweiter Vorstrafe nach Abs 1
  (`gefahr_erhoeht`, `zweite_vorstrafe_erhoeht`); eine erste Vorstrafe reicht nicht (`erste_vorstrafe_nicht_erhoeht`).
* Die verantwortliche Person nach § 35 Abs 3 hat keinen höheren Rahmen: 7 270 Euro bleibt die Obergrenze, auch bei Wiederholung.

## Geltungsbeginn

Gelesen: § 37 (Übergang: Meldung oder Antrag binnen sechs Monaten nach Inkrafttreten) und § 37a Abs 1 (die Änderungen von § 35
durch BGBl. I Nr. 105/2016 treten am 29. April 2017 in Kraft). Die Titelliste (`P4`) nennt den 29. April 2017 für § 35 und den
20. März 2008 für § 28. Die Funktionen `abs1ZurZeit`, `abs2ZurZeit` und `entziehungZurZeit` geben vor diesen Daten `none`.

## Nicht modelliert

* § 35 Abs 1 Z 1 bis 16 und Abs 2 Z 1 bis 16 (einzelne Pflichten): nur der Strafrahmen ist erfasst.
* § 28 Abs 1 Z 1 und 2 (Wegfall von Voraussetzungen, Mängelbeseitigung) und § 28 Abs 2 (Untersagung der Tätigkeit einer
  verantwortlichen Person ab drei Strafen): nicht modelliert.
* Das Fünfjahresfenster in § 28 Abs 1 Z 3: die Zählweise ist eine Annahme (der Jahrestag zählt mit), der Wortlaut sagt es nicht.
  Eine Lesart ‚Abstand zwischen den Strafen‘ ist nicht modelliert.
* Allgemeines Verwaltungsstrafrecht (Tatzeit, Milderung, Verjährung, Zusammentreffen): nicht im Abruf.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GSG.Strafen

open AustrianLawLean.Grundlagen

/-- Eine Verwaltungsstrafe mit Datum und Betrag in Cent. -/
structure Strafe where
  /-- Datum der Bestrafung. -/
  datum : Datum
  /-- Verhängte Geldstrafe in Cent. -/
  cent : Nat
  deriving DecidableEq, Repr

/-- Höchststrafe nach § 35 Abs 1 und 3 in Cent (7 270 Euro). -/
def rahmenAbs1 : Nat := 727000

/-- Höchststrafe nach § 35 Abs 2 in Cent (36 340 Euro). -/
def rahmenAbs2 : Nat := 3634000

/-- Der Strafrahmen für eine Tat nach § 35 Abs 1 (Lesart siehe Dateikopf): der Rahmen des Abs 2 bei schwerwiegender Gefahr oder
bei zweiter Vorstrafe nach Abs 1, sonst der des Abs 1. -/
def abs1Eskaliert (gefahr : Bool) (vorstrafenAbs1 : Nat) : Nat :=
  if gefahr || 2 ≤ vorstrafenAbs1 then rahmenAbs2 else rahmenAbs1

/-- Der Rahmen nach § 35 Abs 1 und 3 ab dem 29. April 2017 (Titelliste `P4`); vorher `none`. -/
def abs1ZurZeit (stichtag : Datum) : Option Nat :=
  if Datum.le { jahr := 2017, monat := 4, tag := 29 } stichtag then some rahmenAbs1 else none

/-- Der Rahmen nach § 35 Abs 2 ab dem 29. April 2017 (Titelliste `P4`); vorher `none`. -/
def abs2ZurZeit (stichtag : Datum) : Option Nat :=
  if Datum.le { jahr := 2017, monat := 4, tag := 29 } stichtag then some rahmenAbs2 else none

/-- Das Fünfjahresfenster des § 28 Abs 1 Z 3, gemessen am Entziehungsdatum. Annahme (Zählweise): der Jahrestag zählt mit. -/
def imFenster (entziehung : Datum) (s : Strafe) : Bool :=
  Datum.le s.datum entziehung && Datum.le entziehung (s.datum.plusJahre 5)

/-- § 28 Abs 1 Z 3: mindestens dreimal nach § 35 Abs 1 innerhalb von fünf Jahren. -/
def entziehungZ3 (entziehung : Datum) (abs1 : List Strafe) : Bool :=
  3 ≤ (abs1.filter (imFenster entziehung)).length

/-- § 28 Abs 1 Z 4: mindestens zweimal nach § 35 Abs 2. Der Wortlaut nennt keine Zeitgrenze; sie fehlt hier auch. -/
def entziehungZ4 (abs2 : List Strafe) : Bool :=
  2 ≤ abs2.length

/-- Die Entziehung nach § 28 Abs 1 (Z 3 oder Z 4) ab dem 20. März 2008 (Titelliste `P4`); vorher `none`. -/
def entziehungZurZeit (stichtag entziehung : Datum) (abs1 abs2 : List Strafe) : Option Bool :=
  if Datum.le { jahr := 2008, monat := 3, tag := 20 } stichtag then
    some (entziehungZ3 entziehung abs1 || entziehungZ4 abs2)
  else none

/-! ## Sätze -/

/-- Eine Tat nach Abs 1 ohne Gefahr mit einer Vorstrafe bekommt den Rahmen des Abs 1. -/
theorem erste_vorstrafe_nicht_erhoeht :
    abs1Eskaliert false 1 = rahmenAbs1 := by
  decide

/-- Zwei Vorstrafen nach Abs 1 genügen für den höheren Rahmen. -/
theorem zweite_vorstrafe_erhoeht :
    abs1Eskaliert false 2 = rahmenAbs2 := by
  decide

/-- Eine schwerwiegende Gefahr genügt ohne Vorstrafe für den höheren Rahmen. -/
theorem gefahr_erhoeht :
    abs1Eskaliert true 0 = rahmenAbs2 := by
  decide

/-- Drei Strafen nach Abs 1 im Fenster genügen für Z 3; zwei genügen nicht (Grenze). -/
theorem z3_drei_im_fenster :
    entziehungZ3 { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩,
          ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] = true ∧
    entziehungZ3 { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] = false := by
  decide

/-- Z 3 kennt eine Zeitgrenze: drei Strafen, von denen eine vor dem Fenster liegt, genügen nicht. -/
theorem z3_fenster_grenze :
    entziehungZ3 { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2006, monat := 12, tag := 31 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩,
          ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] = false := by
  decide

/-- Fenster, Außenrand: eine Strafe am 1. Juni 2007 zählt bei der Entziehung am 1. Juni 2012 (Jahrestag), am 2. Juni 2012 nicht mehr. -/
theorem fenster_grenze :
    imFenster { jahr := 2012, monat := 6, tag := 1 } ⟨{ jahr := 2007, monat := 6, tag := 1 }, 0⟩ = true ∧
    imFenster { jahr := 2012, monat := 6, tag := 2 } ⟨{ jahr := 2007, monat := 6, tag := 1 }, 0⟩ = false := by
  decide

/-- Z 4 kennt keine Zeitgrenze: zwei Strafen nach Abs 2 im Abstand von zehn Jahren genügen. -/
theorem z4_ohne_frist :
    entziehungZ4 [ ⟨{ jahr := 2000, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩ ] = true := by
  decide

/-- Z 4: eine Strafe nach Abs 2 allein genügt nicht. -/
theorem z4_eine_strafe :
    entziehungZ4 [ ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩ ] = false := by
  decide

/-- Zeitgrenze des Strafrahmens: am 28. April 2017 nicht festgestellt, am 29. April 2017 der Rahmen von 7 270 Euro. -/
theorem abs1_zeitgrenze :
    abs1ZurZeit { jahr := 2017, monat := 4, tag := 28 } = none ∧
    abs1ZurZeit { jahr := 2017, monat := 4, tag := 29 } = some 727000 := by
  decide

/-- Zeitgrenze des Rahmens nach Abs 2: am 28. April 2017 nicht festgestellt, am 29. April 2017 der Rahmen von 36 340 Euro. -/
theorem abs2_zeitgrenze :
    abs2ZurZeit { jahr := 2017, monat := 4, tag := 28 } = none ∧
    abs2ZurZeit { jahr := 2017, monat := 4, tag := 29 } = some 3634000 := by
  decide

/-- Zeitgrenze der Entziehung: am 19. März 2008 nicht festgestellt, am 20. März 2008 mit Z 4 festgestellt. -/
theorem entzug_zeitgrenze :
    entziehungZurZeit { jahr := 2008, monat := 3, tag := 19 } { jahr := 2010, monat := 1, tag := 1 } [] [] = none ∧
    entziehungZurZeit { jahr := 2008, monat := 3, tag := 20 } { jahr := 2010, monat := 1, tag := 1 } []
        [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩ ] = some true := by
  decide

/-- Nicht-Leerheit: beide Rahmen werden ausgegeben, je nach Eingabe. -/
example : abs1Eskaliert true 0 = rahmenAbs2 ∧ abs1Eskaliert false 0 = rahmenAbs1 := by
  decide

end AustrianLawLean.GSG.Strafen
