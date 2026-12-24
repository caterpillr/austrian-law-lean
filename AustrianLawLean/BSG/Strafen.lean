import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Strafenfenster
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Blutsicherheit: Strafrahmen, Eskalation und Entziehung der Bewilligung (§§ 20, 22, 29 BSG 1999)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Blutsicherheitsgesetz 1999 (BSG 1999),
Gesetzesnummer `10011145`: § 20 (`NOR40068881`), § 22 (`NOR40111102`), § 29 (`NOR40217469`), StF BGBl. I Nr. 44/1999.

Die Titelliste nennt für § 20 das Datum 1. Jänner 2006 und
für § 22 das Datum 22. Jänner 2010. Frühere Fassungen dieser Paragraphen sind nicht gelesen; deshalb geben `entziehungZurZeit`
und `rahmenZurZeit` vor diesen Daten `none` zurück.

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

Suchweg am 24. Dezember 2026: Suchwort ‚Blutsicherheitsgesetz‘ bei `Justiz`, `Vwgh`, `Vfgh`, `Lvwg` und `Bvwg`, je in den
Rechtssätzen und in den Entscheidungstexten. Zu § 20 (Entziehung) ergab sich dabei keine Entscheidung. Zu § 22 liegt vor:

* VwGH 14. November 2019, Ra 2018/11/0065 (ECLI:AT:VWGH:2019:RA2018110065.L00): Die Bestrafung nach § 22 Abs 2 Z 2 wegen einer
  Blutabnahme, die der Patient selbst zurückerhalten sollte, wurde aufgehoben, weil der Bestrafte nicht unmittelbarer Täter war
  (Rn 16 bis 20). Die Frage, »ob und inwieweit auch Eigenblutspenden vom Anwendungsbereich des BSG 1999 erfasst sind«, ließ der VwGH offen (Rn 21, ECLI:AT:VWGH:2019:RA2018110065.L00).
* LVwG Wien 2. Jänner 2018, VGW-001/062/8778/2017 (ECLI:AT:LVWGWI:2018:VGW.001.062.8778.2017): wandte das BSG 1999 auf
  diese Eigenblutentnahme an (vom VwGH aufgehoben). LVwG Wien 5. Dezember 2019, VGW-001/009/15465/2019/E
  (ECLI:AT:LVWGWI:2019:VGW.001.009.15465.2019.E): im zweiten Rechtsgang eingestellt, auch wegen Strafbarkeitsverjährung.


Die Anwendungen unten zu § 20 sind Anwendung des Wortlauts.

Zu getilgten Verwaltungsstrafen bei einer Entziehung sind drei Entscheidungen des VwGH zur Zuverlässigkeit gelesen (Abfrage und
Fundstellen im Dateikopf von `GSG/Strafen.lean`). Nach denen von 1999 und 2013 dürfen getilgte Strafen bei einer Prüfung der
Zuverlässigkeit berücksichtigt werden; nach der von 2013 folgt die fehlende Zuverlässigkeit dann aber nicht zwingend. Für
Entziehungsgründe wie § 20 Z 3 und 4, die eine Zahl von Bestrafungen nennen, entscheiden die gelesenen Texte die Frage nicht.
Wo es wegen älterer Strafen darauf ankommen kann, bleibt das Modell bei `offen`.

Lesart zu § 22 Abs 2 (Schluss): Der Satz steht am Ende des Abs 2, nennt aber ausdrücklich Taten „gemäß Abs. 1“. Das Modell
liest ihn so, dass eine Tat nach Abs 1 bei schwerwiegender Gefahr oder bei zweiter Vorstrafe nach Abs 1 den höheren Rahmen
des Abs 2 bekommt. Die Materialien sind nicht gelesen. Die Gefahr ist eine Wertung; § 22 verlangt sie für Leben oder Gesundheit
(§ 35 Abs 2 GSG dagegen für Leben und Gesundheit).

Lesart zu § 20 Z 4: ‚schwerwiegend‘ ist ein eigenes Merkmal jeder Strafe nach Abs 2 (Eingabe `StrafeAbs2.schwerwiegend`,
Voreinstellung `.offen`); der Wortlaut sagt nicht, dass jede Übertretung nach Abs 2 schon schwerwiegend ist.

## Befunde

* Eine Tat nach § 22 Abs 1 bekommt den höheren Rahmen bei schwerwiegender Gefahr oder wenn der Täter schon zweimal nach Abs 1
  bestraft ist; eine erste Vorstrafe reicht nicht (`bsg_erste_vorstrafe_nicht_erhoeht`, `bsg_zweite_vorstrafe_erhoeht`,
  `bsg_gefahr_erhoeht`). Ist die Gefahr offen und gibt es höchstens eine Vorstrafe, bleibt der Rahmen offen
  (`bsg_gefahr_offen`).
* Die Entziehung nach § 20 Z 3 verlangt zwei Strafen nach § 22 Abs 1 im Fünfjahresfenster und eine Summe über 7 260 Euro.
  Die Grenze ist genau: 726 000 Cent sind nicht genug, 726 001 Cent reichen (`entzug_z3_grenze`). § 20 Z 4 verlangt zwei
  schwerwiegende Strafen nach § 22 Abs 2 im Fenster, ohne Summe (`entziehungZ4`); solange das Merkmal offen ist, ist auch die
  Entziehung offen (`bsg_entzug_z4_schwere_offen`). `entziehungZurZeit` verbindet beide mit ‚oder‘.
* „innerhalb von fünf Jahren“ lässt sich als Rückschau vom Entziehungsdatum oder als Abstand zwischen den Strafen lesen.
  Wo nur die zweite Lesart zur Entziehung führt, bleibt das Ergebnis `offen` (`entzug_lesarten_offen`).
* § 22 Abs 1 nennt 7 270 Euro, § 20 Z 3 nennt 7 260 Euro. Der Wortlaut hat zwei Beträge. Das Modell führt beide wörtlich, ohne
  sie anzugleichen; ob das ein Fehler im Gesetz ist, ist nicht entschieden.
* § 29 Abs 1: Vor dem 11. März 1999 verwirklichte Sachverhalte fallen nicht unter dieses Gesetz (`bsg_anwendbar_grenze`). Eine
  Strafe, die bis zum 10. März 1999 datiert ist, kann deshalb nicht nach diesem Gesetz verhängt worden sein;
  `entziehungZurZeit` gibt dann `none` (`bsg_entzug_unmoegliche_strafe`).

## Geltungsbeginn

Gelesen: § 29 Abs 1 bis 8 (Inkrafttreten 1. Jänner 1999, Anwendung nur auf Sachverhalte nach dem 10. März 1999; Euro ab
1. Jänner 2002; Änderungen 2005, 2006, 2009, 2018, 2019; Abs 5 zu anhängigen Verfahren). Die Funktionen nehmen ein Datum als
`stichtag` (Tat- oder Entziehungsdatum). Vor den Titel-Daten 1. Jänner 2006 (§ 20) und 22. Jänner 2010 (§ 22) ist die
Fassung nicht gelesen: `entziehungZurZeit` und `rahmenZurZeit` geben `none`. Ein Strafrahmen in Schilling (Tat vor 2002)
wird nicht gerechnet. Die Tatzeit im Verwaltungsstrafrecht ist eine allgemeine Regel, nicht gelesen.

## Nicht modelliert

* § 20 Z 1 und 2 (Wegfall einer Bewilligungsvoraussetzung, Mängelbeseitigung): nicht modelliert.
* § 22 Abs 1 und 2 Einzeltatbestände (Ziffern 1 bis 12): nur der Strafrahmen.
* § 22 Abs 3 (Versuch ist strafbar) und § 22a.
* Die Subsidiarität (‚sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren
  Handlung erfüllt‘): Der Rahmen gilt nur für die Verwaltungsübertretung.
* § 29 Abs 5 (anhängige Verfahren nach der Rechtslage bis 2005): Verfahrensfrage, nicht als Eingabe modelliert.
* Tilgung (§ 55 Abs 1 und 2 VStG, BGBl. I Nr. 57/2018, gelesen am 24. Dezember 2026): Sofern gesetzlich nicht anderes bestimmt
  ist, zieht ein Straferkenntnis keine Straffolgen nach sich und gilt mit Ablauf von fünf Jahren nach Eintritt der Rechtskraft als
  getilgt; getilgte Strafen werden bei der Strafbemessung nicht berücksichtigt. In den gelesenen Fassungen der beiden
  Gesetze steht dazu nichts anderes. Rechtskraft und Tag der Rechtskraft sind keine Eingaben: Die Listen enthalten rechtskräftige
  Strafen, und `vorstrafenAbs1` zählt nur nicht getilgte (Anwendung des Wortlauts). Eine Strafe, die höchstens fünf Jahre vor
  dem Entziehungsdatum verhängt wurde, ist noch nicht getilgt, weil die Rechtskraft nicht vor der Bestrafung liegt. Ob eine
  getilgte Strafe bei der Entziehung noch zählt, sagt § 55 nicht ausdrücklich; wo es darauf ankommen kann, ist das Ergebnis
  `offen`. Frühere Fassungen des § 55 sind nicht gelesen.
* Ob eine nach dem höheren Rahmen bestrafte Tat nach Abs 1 als Strafe „gemäß § 22 Abs. 1“ oder „Abs. 2“ zählt: nicht entschieden;
  die Zuordnung zu den beiden Listen ist Eingabe.
* Materialien zu den Beträgen 7 260 und 7 270 Euro: nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 22, 29 BSG 1999: Strafrahmen, Entziehung der Betriebsbewilligung, Anwendungsbeginn | `bsg_weitere_strafe_hebt_z4_nicht_auf`, `entzug_lesarten_offen`

namespace AustrianLawLean.BSG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Strafenfenster (Strafe imFenster abErster)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)

/-- Die Grenze des § 29 Abs 1: Anwendung nur auf Sachverhalte nach dem 10. März 1999. -/
def anwendbarNach : Datum := { jahr := 1999, monat := 3, tag := 10 }

/-- § 29 Abs 1 zweiter Satz: ein Sachverhalt, der sich nach dem 10. März 1999 verwirklicht, fällt unter das Gesetz. -/
def anwendbar (stichtag : Datum) : Bool := Datum.lt anwendbarNach stichtag

/-- Höchststrafe nach § 22 Abs 1 in Cent (7 270 Euro, § 29 Abs 2). -/
def rahmenAbs1 : Nat := 727000

/-- Höchststrafe nach § 22 Abs 2 in Cent (36 340 Euro, § 29 Abs 2). -/
def rahmenAbs2 : Nat := 3634000

/-- Der Strafrahmen einer Tat. `offen` heißt: Er hängt an der Wertung der Gefahr. -/
inductive Rahmen where
  /-- Höchstbetrag in Cent. -/
  | bis (cent : Nat)
  /-- Höchstbetrag noch offen. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Rahmen := Verfeinerbar.flach Rahmen.offen

/-- Der Strafrahmen für eine Tat nach § 22 Abs 1 (Lesart siehe Dateikopf): der Rahmen des Abs 2 bei schwerwiegender Gefahr
für Leben oder Gesundheit oder bei zweiter Vorstrafe nach Abs 1, sonst der des Abs 1. -/
def rahmenEskaliert (gefahr : Wertung) (vorstrafenAbs1 : Nat) : Rahmen :=
  if 2 ≤ vorstrafenAbs1 then .bis rahmenAbs2
  else match gefahr with
    | .ja => .bis rahmenAbs2
    | .nein => .bis rahmenAbs1
    | .offen => .offen

/-- Der Strafrahmen ab dem 22. Jänner 2010 (Titelliste für § 22); vorher `none`. `vorstrafenAbs1` zählt nur rechtskräftige,
nicht getilgte Strafen (§ 55 VStG). -/
def rahmenZurZeit (stichtag : Datum) (gefahr : Wertung) (vorstrafenAbs1 : Nat) : Option Rahmen :=
  if Datum.le { jahr := 2010, monat := 1, tag := 22 } stichtag then some (rahmenEskaliert gefahr vorstrafenAbs1)
  else none

/-- Eine Strafe nach § 22 Abs 2 mit dem Merkmal des § 20 Z 4. -/
structure StrafeAbs2 extends Strafe where
  /-- Die Verletzung, für die bestraft wurde, ist ‚schwerwiegend‘ (§ 20 Z 4). -/
  schwerwiegend : Wertung := .offen
  deriving DecidableEq, Repr

/-- Verbindet die beiden Lesarten von „innerhalb von fünf Jahren“: Gibt schon die Rückschau (A) „ja“, gilt das in beiden
Lesarten. Gibt nur der Abstand zwischen den Strafen (B) „ja“, bleibt es `offen`. Sonst „nein“. -/
def lesarten (rueckschau abstand : Bool) : Wertung :=
  if rueckschau then .ja else if abstand then .offen else .nein

/-- Voraussetzung des § 20 Z 3 an einer Liste von Strafen: mindestens zwei, zusammen über 7 260 Euro. -/
def genugZ3 (strafen : List Strafe) : Bool :=
  2 ≤ strafen.length && 726000 < strafen.foldl (fun acc s => acc + s.cent) 0

/-- § 20 Z 3: mindestens zweimal nach § 22 Abs 1 innerhalb von fünf Jahren, die Geldstrafen zusammen über 7 260 Euro.
Annahme: die Liste enthält nur rechtskräftige Strafen. `ja` kommt nur aus Strafen der letzten fünf Jahre, die noch nicht getilgt
sein können (Dateikopf); ältere Strafen führen höchstens zu `offen`. -/
def entziehungZ3 (entziehung : Datum) (strafen : List Strafe) : Wertung :=
  lesarten (genugZ3 (strafen.filter (imFenster entziehung)))
    (strafen.any fun erste => genugZ3 (abErster entziehung erste strafen))

/-- Mindestens zweimal bestraft innerhalb von fünf Jahren, in beiden Lesarten (siehe `lesarten`). -/
def zweimal (entziehung : Datum) (strafen : List Strafe) : Wertung :=
  lesarten (2 ≤ (strafen.filter (imFenster entziehung)).length)
    (strafen.any fun erste => 2 ≤ (abErster entziehung erste strafen).length)

/-- § 20 Z 4: wegen schwerwiegender Verletzungen mindestens zweimal nach § 22 Abs 2 innerhalb von fünf Jahren, ohne Summe.
`ja`, wenn es schon die sicher schwerwiegenden Strafen ergeben; `nein`, wenn es selbst alle nicht sicher leichten nicht
ergeben; sonst `offen`. Annahme wie bei `entziehungZ3`. -/
def entziehungZ4 (entziehung : Datum) (abs2 : List StrafeAbs2) : Wertung :=
  if zweimal entziehung ((abs2.filter fun s => s.schwerwiegend = .ja).map (·.toStrafe)) = .ja then .ja
  else if zweimal entziehung ((abs2.filter fun s => s.schwerwiegend ≠ .nein).map (·.toStrafe)) = .nein then .nein
  else .offen

/-- Die Entziehung nach § 20 (Z 3 oder Z 4) ab dem 1. Jänner 2006 (§ 29 Abs 4). Ergebnis `nein` heißt nur: weder nach Z 3
noch nach Z 4; die Gründe der Z 1 und 2 sind nicht geprüft. `none`, wenn die Fassung nicht gelesen ist (vor 2006) oder eine
Strafe bis zum 10. März 1999 datiert ist, was unmöglich ist (§ 29 Abs 1). Annahme: Das Verfahren war am 31. Dezember 2005
nicht schon anhängig, sonst gilt die frühere Rechtslage weiter (§ 29 Abs 5). -/
def entziehungZurZeit (entziehung : Datum) (abs1 : List Strafe) (abs2 : List StrafeAbs2) : Option Wertung :=
  if Datum.le { jahr := 2006, monat := 1, tag := 1 } entziehung &&
      (abs1 ++ abs2.map (·.toStrafe)).all (fun s => anwendbar s.datum) then
    some (Wertung.oder (entziehungZ3 entziehung abs1) (entziehungZ4 entziehung abs2))
  else none

/-! ## Sätze -/

/-- Ausgewiesen: Ohne schwerwiegende Gefahr und mit höchstens einer Vorstrafe nach Abs 1 bleibt es beim Rahmen des Abs 1. -/
theorem bsg_erste_vorstrafe_nicht_erhoeht (n : Nat) (h : n < 2) : rahmenEskaliert .nein n = .bis rahmenAbs1 := by
  have : ¬ 2 ≤ n := by omega
  simp [rahmenEskaliert, this]

/-- Ausgewiesen: Ab zwei Vorstrafen nach Abs 1 gilt der höhere Rahmen. -/
theorem bsg_zweite_vorstrafe_erhoeht (gefahr : Wertung) (n : Nat) (h : 2 ≤ n) :
    rahmenEskaliert gefahr n = .bis rahmenAbs2 := by
  simp [rahmenEskaliert, h]

/-- Ausgewiesen: Eine schwerwiegende Gefahr genügt bei jeder Zahl von Vorstrafen. -/
theorem bsg_gefahr_erhoeht (n : Nat) : rahmenEskaliert .ja n = .bis rahmenAbs2 := by
  simp [rahmenEskaliert]

/-- Ist die Gefahr nicht beurteilt und gibt es höchstens eine Vorstrafe, ist der Rahmen offen. -/
theorem bsg_gefahr_offen (n : Nat) (h : n < 2) : rahmenEskaliert .offen n = .offen := by
  have : ¬ 2 ≤ n := by omega
  simp [rahmenEskaliert, this]

/-- Der Rahmen ist in der Wertung der Gefahr monoton: Was schon entschieden ist, ändert keine Beurteilung. -/
theorem bsg_rahmen_monoton (n : Nat) : Monoton (fun g : Wertung => rahmenEskaliert g n) := by
  intro a a' h
  cases h with
  | inl h =>
    subst h
    by_cases h2 : 2 ≤ n
    · exact Or.inr (by simp [rahmenEskaliert, h2])
    · exact Or.inl (by simp [rahmenEskaliert, h2])
  | inr h => subst h; exact Or.inr rfl

example : rahmenEskaliert .nein 1 = .bis 727000 ∧ rahmenEskaliert .nein 2 = .bis 3634000 := by
  decide

/-- Ausgewiesen. Grenze der Anwendung: am 10. März 1999 verwirklicht gilt das Gesetz nicht, am 11. März 1999 schon. -/
theorem bsg_anwendbar_grenze :
    anwendbar { jahr := 1999, monat := 3, tag := 10 } = false ∧
    anwendbar { jahr := 1999, monat := 3, tag := 11 } = true := by
  decide

/-- Zeitgrenze des Strafrahmens: am 21. Jänner 2010 nicht festgestellt, am 22. Jänner 2010 der Rahmen des Abs 1. -/
theorem rahmen_zeitgrenze :
    rahmenZurZeit { jahr := 2010, monat := 1, tag := 21 } .nein 0 = none ∧
    rahmenZurZeit { jahr := 2010, monat := 1, tag := 22 } .nein 0 = some (.bis 727000) := by
  decide

/-- Entziehung § 20 Z 3, Grenze der Summe: genau 7 260 Euro reichen nicht, 7 260,01 Euro reichen. -/
theorem entzug_z3_grenze :
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 363000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 363000⟩ ] = .nein ∧
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 363000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 363001⟩ ] = .ja := by
  decide

/-- Entziehung § 20 Z 3, Zahl der Strafen: eine Strafe allein genügt nicht, auch nicht über der Summe. -/
theorem entzug_z3_eine_strafe :
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 1000000⟩ ] = .nein := by
  decide

/-- Fenster, Außenrand: eine Strafe am 1. Juni 2005 zählt bei der Entziehung am 1. Juni 2010 (Jahrestag), am 2. Juni 2010 nicht mehr. -/
theorem entzug_fenster_grenze :
    imFenster { jahr := 2010, monat := 6, tag := 1 } ⟨{ jahr := 2005, monat := 6, tag := 1 }, 0⟩ = true ∧
    imFenster { jahr := 2010, monat := 6, tag := 2 } ⟨{ jahr := 2005, monat := 6, tag := 1 }, 0⟩ = false := by
  decide

/-- Fenster: Strafen von 2002 und 2009 liegen mehr als fünf Jahre auseinander; in beiden Lesarten reicht es nicht. -/
theorem entzug_fenster :
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2002, monat := 1, tag := 1 }, 500000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 500000⟩ ] = .nein := by
  decide

/-- Die beiden Lesarten gehen auseinander: Strafen 2002 und 2004, Entziehung 2012. Die Rückschau zählt keine, der Abstand
zwischen den Strafen ist kleiner als fünf Jahre. Das Ergebnis ist `offen`. -/
theorem entzug_lesarten_offen :
    entziehungZ3 { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2002, monat := 1, tag := 1 }, 500000⟩, ⟨{ jahr := 2004, monat := 1, tag := 1 }, 500000⟩ ] = .offen
    := by
  decide

/-- Entziehung § 20 Z 4: zwei schwerwiegende Strafen im Fenster genügen, ohne Summe. -/
example :
    entziehungZ4 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨⟨{ jahr := 2008, monat := 1, tag := 1 }, 0⟩, .ja⟩, ⟨⟨{ jahr := 2009, monat := 1, tag := 1 }, 0⟩, .ja⟩ ] = .ja := by
  decide

/-- Zwei Strafen nach Abs 2, deren Schwere nicht beurteilt ist: offen. Ist eine davon sicher nicht schwerwiegend, ergibt Z 4
nichts. -/
theorem bsg_entzug_z4_schwere_offen :
    entziehungZ4 { jahr := 2010, monat := 6, tag := 1 }
        [ { datum := { jahr := 2008, monat := 1, tag := 1 }, cent := 0 }, { datum := { jahr := 2009, monat := 1, tag := 1 }, cent := 0 } ] = .offen ∧
    entziehungZ4 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨⟨{ jahr := 2008, monat := 1, tag := 1 }, 0⟩, .nein⟩, ⟨⟨{ jahr := 2009, monat := 1, tag := 1 }, 0⟩, .ja⟩ ] = .nein := by
  decide

/-- Die Entziehung vor dem 1. Jänner 2006 ist nicht festgestellt (Fassung nicht gelesen). -/
theorem entzug_vor_2006_nicht_festgestellt :
    entziehungZurZeit { jahr := 2005, monat := 12, tag := 31 } [] [] = none := by
  decide

/-- Eine Strafe vom 10. März 1999 kann nicht nach diesem Gesetz verhängt worden sein: keine Antwort. Eine vom 11. März 1999
zählt. -/
theorem bsg_entzug_unmoegliche_strafe :
    entziehungZurZeit { jahr := 2006, monat := 1, tag := 1 } [ ⟨{ jahr := 1999, monat := 3, tag := 10 }, 0⟩ ] [] = none ∧
    entziehungZurZeit { jahr := 2006, monat := 1, tag := 1 } [ ⟨{ jahr := 1999, monat := 3, tag := 11 }, 0⟩ ] [] = some .nein ∧
    entziehungZurZeit { jahr := 2006, monat := 1, tag := 1 } []
        [ ⟨⟨{ jahr := 1999, monat := 3, tag := 10 }, 0⟩, .ja⟩ ] = none := by
  decide

/-- Entziehung ab 2006: Z 4 allein genügt, auch ohne Z 3 (Oder-Verbindung). -/
theorem bsg_entzug_z4_allein :
    entziehungZurZeit { jahr := 2010, monat := 6, tag := 1 } []
        [ ⟨⟨{ jahr := 2008, monat := 1, tag := 1 }, 0⟩, .ja⟩, ⟨⟨{ jahr := 2009, monat := 1, tag := 1 }, 0⟩, .ja⟩ ] = some .ja := by
  decide

/-- Der Abstand zwischen den Strafen endet am fünften Jahrestag: 1. Jänner 2009 nach 1. Jänner 2004 bleibt `offen`,
2. Jänner 2009 führt in keiner Lesart zur Entziehung. -/
theorem bsg_abstand_grenze :
    entziehungZ3 { jahr := 2015, monat := 6, tag := 1 } [ ⟨{ jahr := 2004, monat := 1, tag := 1 }, 500000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 500000⟩ ] = .offen ∧
    entziehungZ3 { jahr := 2015, monat := 6, tag := 1 } [ ⟨{ jahr := 2004, monat := 1, tag := 1 }, 500000⟩, ⟨{ jahr := 2009, monat := 1, tag := 2 }, 500000⟩ ] = .nein := by
  decide

/-- Alle drei Ausgänge des § 20 ab 2006: Z 3 allein führt zu `ja`, zwei weit zurückliegende schwerwiegende Strafen zu `offen`,
eine einzelne schwerwiegende Strafe zu `nein`. -/
theorem bsg_entzug_ausgaenge :
    entziehungZurZeit { jahr := 2010, monat := 6, tag := 1 } [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 500000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 500000⟩ ] [] = some .ja ∧
    entziehungZurZeit { jahr := 2012, monat := 6, tag := 1 } []
        [ ⟨⟨{ jahr := 2002, monat := 1, tag := 1 }, 0⟩, .ja⟩, ⟨⟨{ jahr := 2004, monat := 1, tag := 1 }, 0⟩, .ja⟩ ] = some .offen ∧
    entziehungZurZeit { jahr := 2010, monat := 6, tag := 1 } [] [ ⟨⟨{ jahr := 2009, monat := 1, tag := 1 }, 0⟩, .ja⟩ ] = some .nein := by
  decide

/-- Zeitgrenze des § 20: Am 1. Jänner 2006 ist die Entziehung festgestellt. Strafen nach Abs 1 zählen nur für Z 3: Zwei solche
Strafen ohne die nötige Summe führen zu `nein`, obwohl zwei schwerwiegende Strafen nach Abs 2 genügen würden. -/
theorem entzug_zeitgrenze_2006 :
    entziehungZurZeit { jahr := 2006, monat := 1, tag := 1 }
        [ ⟨{ jahr := 2004, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2005, monat := 1, tag := 1 }, 100⟩ ] [] = some .nein ∧
    entziehungZurZeit { jahr := 2006, monat := 1, tag := 1 } []
        [ ⟨⟨{ jahr := 2004, monat := 1, tag := 1 }, 100⟩, .ja⟩, ⟨⟨{ jahr := 2005, monat := 1, tag := 1 }, 100⟩, .ja⟩ ] = some .ja := by
  decide

/-- Innenrand: Eine Strafe vom Tag der Entziehung selbst zählt mit, in der Rückschau und beim Abstand zwischen den Strafen. -/
theorem bsg_strafe_am_entziehungstag :
    entziehungZ4 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨⟨{ jahr := 2008, monat := 1, tag := 1 }, 0⟩, .ja⟩, ⟨⟨{ jahr := 2010, monat := 6, tag := 1 }, 0⟩, .ja⟩ ] = .ja ∧
    (abErster { jahr := 2010, monat := 6, tag := 1 } ⟨{ jahr := 2008, monat := 1, tag := 1 }, 0⟩
        [ ⟨{ jahr := 2010, monat := 6, tag := 1 }, 0⟩ ]).length = 1 := by
  decide

/-- Ausgewiesen: `zweimal` ist genau dann `ja`, wenn zwei Strafen im Fünfjahresfenster vor der Entziehung liegen. -/
theorem zweimal_ja_gdw (e : Datum) (l : List Strafe) :
    zweimal e l = .ja ↔ 2 ≤ (l.filter (imFenster e)).length := by
  unfold zweimal lesarten
  by_cases h : 2 ≤ (l.filter (imFenster e)).length
  · simp [h]
  · simp only [h, decide_false, Bool.false_eq_true, ite_false, iff_false]
    split <;> decide

/-- Eine weitere Strafe nach Abs 2 in der Liste hebt ein `ja` nach § 20 Z 4 nie auf. -/
theorem bsg_weitere_strafe_hebt_z4_nicht_auf (e : Datum) (s : StrafeAbs2) (l : List StrafeAbs2) (h : entziehungZ4 e l = .ja) :
    entziehungZ4 e (s :: l) = .ja := by
  have h1 : zweimal e ((l.filter fun s => s.schwerwiegend = .ja).map (·.toStrafe)) = .ja := by
    unfold entziehungZ4 at h
    split at h
    · assumption
    · split at h <;> cases h
  have h2 : zweimal e (((s :: l).filter fun s => s.schwerwiegend = .ja).map (·.toStrafe)) = .ja := by
    rw [zweimal_ja_gdw] at h1 ⊢
    by_cases hs : s.schwerwiegend = .ja
    · simp only [List.filter_cons, hs, decide_true, ite_true, List.map_cons]
      split
      · simp only [List.length_cons]; omega
      · exact h1
    · simpa [List.filter_cons, hs] using h1
  unfold entziehungZ4
  rw [ite_eq_left h2]

end AustrianLawLean.BSG.Strafen
