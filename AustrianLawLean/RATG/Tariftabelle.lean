import AustrianLawLean.RATG.Geltung
import AustrianLawLean.RATG.Zuschlaege

/-!
# Der Tarif (Anlage 1 RATG): Stufen, Beträge und Rechenregeln

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, RATG (Gesetzesnummer `10002143`): Anl. 1 (`NOR40263879`).

Dazu die drei Verordnungen nach § 25 RATG, deren Anlagen die Beträge ab dem jeweiligen Tag festsetzen: BGBl. II Nr. 379/2007 (Zuschlag 11,5 vH, zu TP 9 Z 4 4 vH, Leistungen nach dem 31. Dezember 2007), BGBl. II Nr. 393/2015 (12 vH, nach dem 31. Dezember 2015) und BGBl. II Nr. 131/2023 (20 vH, nach dem 30. April 2023). Gelesen am 24. Dezember 2026. Eine spätere Zuschlagsverordnung ergab die Suche im BGBl nach ‚Rechtsanwaltstarif‘ nicht.

Die Grundbeträge sind die Zahlen im Gesetzestext der Anlage; die Fußnoten (‚Anm.‘) der Anlage nennen die Beträge ab 2016 und 2023, die Verordnung 2007 nur ihre Anlage. Die Zahlen wurden maschinell aus Gesetzestext und Verordnungsanlagen gezogen und verglichen: Jeder Betrag jeder Verordnung ergibt sich aus dem vorigen durch den Zuschlag mit Aufrunden auf 10 Cent (§ 25). Deshalb rechnet das Modell die Fassungen mit `Zuschlaege.verordnungsbetrag` und hält keine drei Tabellen; die Sätze `ratgTarif_anlage2008`, `ratgTarif_anlage2016` und `ratgTarif_anlage2023` vergleichen mit den kundgemachten Zahlen.

Zitate (Anlage 1, Tarifpost 1, als Muster des Aufbaus der Tarifposten 1 bis 3):
* „bei einer Bemessungsgrundlage“
* „über 10 170 Euro bis einschließlich 34 820 Euro“
* „für je angefangene weitere 1 450 Euro um 2,70 Euro (Anm. 1) mehr,“
* „über 36 340 Euro bis einschließlich 363 360 Euro“
* „überdies vom Mehrbetrag“
* „jedoch nie mehr als 208,20 Euro (Anm. 13) bzw. nie mehr als 225,20 Euro in Verbandsklageverfahren auf Abhilfe gemäß §§ 623 ff. ZPO.“

Zitate zu § 1 Abs 1 und § 25: siehe `Geltung` und `Zuschlaege`.

## Rechtsprechung

Die Staffel ist mit veröffentlichten Kostenentscheidungen verglichen (abgefragt am 24. Dezember 2026, RIS Justiz, Entscheidungstexte):

* OGH 8 Ob 32/26b (24. März 2026): Bemessungsgrundlage 55 045,34 Euro, ‚Ansatz TP 3C daher: 1.492,70 EUR‘; die Tabelle ergibt denselben Betrag (`ratgTarif_gegenprobe`).
* OLG Innsbruck 2R70/25y (2. Juni 2025; die Liste stammt aus dem Urteil erster Instanz): Ansätze nach TP 1, TP 2, TP 3 A, TP 3 B, TP 3 C und TP 7 für Grundlagen von 3 858, 9 000, 26 531,03, 40 800,55, 44 923,35 und 53 799,35 Euro. Die meisten Beträge stimmen auf den Cent; bei TP 1 liegt die Liste 10 Cent über dem Modell (Rundung), und zwei Positionen mit offenbar anderer, nicht angegebener Grundlage weichen ab.

## Befunde

* **Befund:** Die Höchstbeträge für Verbandsklagen auf Abhilfe hat BGBl. I Nr. 85/2024 (Kundmachung 17. Juli 2024, in Kraft 18. Juli 2024, § 26a Abs 7) eingefügt, also nach der Verordnung 2023. Sie haben keine Fußnote, die Verordnungen nennen sie nicht, und das Modell rechnet sie ungekürzt und ohne Zuschlag (`ratgTarif_verbandsklage_deckel`). Sie liegen unter den allgemeinen Höchstbeträgen (TP 1: 225,20 statt 312,20 Euro).
* **Befund:** Die Verordnung 2007 liegt zwischen dem Gesetzestext und der Fassung 2016. Wer für eine Leistung zwischen 2008 und 2015 mit den Zahlen des Gesetzestextes rechnet, rechnet zu wenig (`ratgTarif_2008_nicht_text`).

## Annahmen

* Die Bemessungsgrundlage ist in Cent gegeben; welche Sache welche Grundlage hat, sagen die Module zu §§ 4 bis 14.
* Die Rundung nach § 1 Abs 1 (`Geltung.ratgRunden`) trifft die Ergebnisse von Rechenoperationen. Bei genau 5 Cent ist die Richtung nicht geregelt; eine `Spanne` trägt dann beide Lesarten.
* Ein Stufenbetrag wird nicht zusätzlich gerundet; er ist in jeder Fassung schon ein Vielfaches von 10 Cent.
* ‚über 34 820 bis 36 340 um … mehr‘ wird als ein weiterer Schritt über den 17 Schritten bis 34 820 gelesen; die Promillesätze über 36 340 und über 363 360 Euro wirken nacheinander (‚überdies‘).
* Maßgebender Tag ist der Tag der Leistung (§ 2 Abs 2 der Verordnungen). Für die Grundbeträge gilt das Modell ab dem 1. Jänner 2005: Die Fassung von 2005 (`NOR40047127`) hat dieselben Grundzahlen. Nach Art 10 § 2 Abs 4 BGBl. I Nr. 113/2003 gelten TP 1 bis 3 in ihrer neuen Fassung nur, wenn die Sache nach dem 31. Dezember 2004 anhängig geworden ist (`Uebergang`); das ist hier Voraussetzung.

## Nicht modelliert

* Tage vor 2005 und die Zuschlagsverordnungen davor.
* Der Einheitssatz, der Streitgenossenzuschlag und die Umsatzsteuer: siehe `Einheitssatz` und `Zuschlaege`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 1 RATG (Stufen und Beträge der Tarifposten 1, 2, 3 A bis C, 5 und 8) | `ratgTarif_anlage2023`, `ratgTarif_grenzen`, `ratgTarif_monoton_stufen`

namespace AustrianLawLean.RATG.Tariftabelle

open AustrianLawLean.Grundlagen
open AustrianLawLean.RATG.Geltung (ratgRunden)
open AustrianLawLean.RATG.Zuschlaege (verordnungsbetrag)

/-! ## Fassungen der Beträge -/

/-- Welche Beträge gelten: Gesetzestext oder die Anlage einer Zuschlagsverordnung. -/
inductive Fassung where
  | text
  | vo2008
  | vo2016
  | vo2023
  deriving DecidableEq, Repr

/-- Die Fassung am Tag der Leistung; vor dem 1. Jänner 2005 `none`. -/
def fassungAm (tag : Datum) : Option Fassung :=
  if Datum.lt tag ⟨2005, 1, 1⟩ then none
  else if Datum.le tag ⟨2007, 12, 31⟩ then some .text
  else if Datum.le tag ⟨2015, 12, 31⟩ then some .vo2008
  else if Datum.le tag ⟨2023, 4, 30⟩ then some .vo2016
  else some .vo2023

/-- Der Betrag in Cent aus der Grundzahl des Gesetzestextes: die Verordnungszuschläge nacheinander, jeder auf 10 Cent aufgerundet
    (§ 25). -/
def betrag (f : Fassung) (grundzahl : Nat) : Nat :=
  match f with
  | .text => grundzahl
  | .vo2008 => verordnungsbetrag grundzahl 115
  | .vo2016 => verordnungsbetrag (verordnungsbetrag grundzahl 115) 120
  | .vo2023 => verordnungsbetrag (verordnungsbetrag (verordnungsbetrag grundzahl 115) 120) 200

/-- Wie `betrag`, für die Zeitversäumnis nach TP 9 Z 4: Die Verordnung 2007 hat dort 4 vH statt 11,5 vH (§ 1 Abs 2 BGBl. II
    Nr. 379/2007). -/
def betragZeitversaeumnis (f : Fassung) (grundzahl : Nat) : Nat :=
  match f with
  | .text => grundzahl
  | .vo2008 => verordnungsbetrag grundzahl 40
  | .vo2016 => verordnungsbetrag (verordnungsbetrag grundzahl 40) 120
  | .vo2023 => verordnungsbetrag (verordnungsbetrag (verordnungsbetrag grundzahl 40) 120) 200

/-! ## Spannen: Rundung mit offener Richtung -/

/-- Ein Betrag in Cent. Bei eindeutiger Rundung sind beide Werte gleich; bei genau 5 Cent oder einer offenen Lesart ist der Betrag
    zwischen `unten` und `oben`. -/
structure Spanne where
  unten : Nat
  oben : Nat
  deriving DecidableEq, Repr

def genau (n : Nat) : Spanne := ⟨n, n⟩

def Spanne.plus (a b : Spanne) : Spanne := ⟨a.unten + b.unten, a.oben + b.oben⟩

def Spanne.mal (k : Nat) (a : Spanne) : Spanne := ⟨k * a.unten, k * a.oben⟩

/-- Höchstbetrag: auf beide Lesarten. -/
def Spanne.deckel (c : Nat) (a : Spanne) : Spanne := ⟨min c a.unten, min c a.oben⟩

/-- Die beiden Lesarten zusammen: von der kleineren bis zur größeren. -/
def Spanne.huelle (a b : Spanne) : Spanne := ⟨min a.unten b.unten, max a.oben b.oben⟩

/-- § 1 Abs 1 auf das Ergebnis einer Rechenoperation: `zaehler / nenner` Cent auf volle 10 Cent; genau in der Mitte beide
    Lesarten. Dasselbe wie `Geltung.ratgRunden`, ganzzahlig gerechnet (`ratgTarif_runden_wie_geltung`). -/
def runden (zaehler nenner : Nat) : Spanne :=
  let q := zaehler / (10 * nenner)
  let r := zaehler % (10 * nenner)
  if 2 * r < 10 * nenner then genau (q * 10)
  else if 10 * nenner < 2 * r then genau ((q + 1) * 10)
  else ⟨q * 10, (q + 1) * 10⟩

/-- Der Bruchteil `z/n` eines Betrags, gerundet; jede Lesart einzeln. -/
def Spanne.anteil (z n : Nat) (a : Spanne) : Spanne :=
  ⟨(runden (a.unten * z) n).unten, (runden (a.oben * z) n).oben⟩

/-! ## Die Staffel der Tarifposten 1 bis 3 -/

/-- Ein Satz der Tarifposten 1, 2, 3 A, 3 B, 3 C: zwölf Stufenbeträge, der Zuschlag je angefangene 1 450 Euro, die beiden
    Promillesätze in Millionsteln und der Höchstbetrag (Grundzahlen des Gesetzestextes). -/
structure Satz where
  stufen : List Nat
  zuschlag : Nat
  satzBis363360 : Nat
  satzDarueber : Nat
  hoechst : Nat
  /-- Höchstbetrag in Verbandsklageverfahren auf Abhilfe; er wird nicht valorisiert. -/
  hoechstVerbandsklage : Nat
  deriving Repr

/-- Die Obergrenzen der zwölf Stufen in Cent. -/
def grenzen : List Nat :=
  [4000, 7000, 11000, 18000, 36000, 73000, 109000, 182000, 363000, 545000, 727000, 1017000]

/-- Die Tarifposten mit eigener Staffel. -/
inductive Post where
  | tp1
  | tp2
  | tp3A
  | tp3B
  | tp3C
  deriving DecidableEq, Repr

/-- Anlage 1, Tarifposten 1, 2 und 3 A bis C.
@key 10002143/anl1/t1/satz1
@key 10002143/anl1/t1/satz3 -/
def satz : Post → Satz
  | .tp1 => ⟨[270, 380, 490, 550, 600, 730, 970, 1060, 1190, 1420, 1760, 2330], 270, 100, 50, 20820, 22520⟩
  | .tp2 => ⟨[1190, 1760, 2330, 2570, 2910, 3490, 4640, 5230, 5800, 6960, 8680, 11580], 1190, 500, 250, 103970, 106870⟩
  | .tp3A => ⟨[2330, 3490, 4640, 5120, 5800, 6960, 9270, 10410, 11580, 13890, 17350, 23120], 2330, 1000, 500, 1386020, 212370⟩
  | .tp3B => ⟨[2910, 4350, 5800, 6400, 7240, 8680, 11580, 13010, 14460, 17350, 21670, 28900], 2910, 1250, 625, 1732530, 265150⟩
  | .tp3C => ⟨[3490, 5230, 6960, 7660, 8680, 10410, 13890, 15630, 17350, 20820, 26010, 34670], 3490, 1500, 750, 2079040, 318260⟩

/-- Die Nummer der Stufe (ab 0) für eine Grundlage, die in eine feste Stufe fällt. -/
def stufe (grenzenListe : List Nat) (bmgl : Nat) : Option Nat :=
  grenzenListe.findIdx? (fun g => decide (bmgl ≤ g))

/-- Die Zahl der angefangenen weiteren 1 450 Euro über `ab`. -/
def schritte (ab bmgl : Nat) : Nat := (bmgl - ab + 144999) / 145000

/-- Der Tarifansatz ohne Höchstbetrag: feste Stufe; bis 34 820 Euro je angefangene 1 450 Euro mehr; bis 36 340 Euro noch ein Zuschlag;
    darüber vom Mehrbetrag die Promillesätze, gerundet. -/
def ansatzOhneDeckel (f : Fassung) (s : Satz) (bmgl : Nat) : Spanne :=
  match stufe grenzen bmgl with
  | some i => genau (betrag f (s.stufen.getD i 0))
  | none =>
    let z := betrag f s.zuschlag
    let a := betrag f (s.stufen.getD 11 0)
    let oben := a + 18 * z
    if bmgl ≤ 3482000 then genau (a + schritte 1017000 bmgl * z)
    else if bmgl ≤ 3634000 then genau oben
    else if bmgl ≤ 36336000 then
      runden (oben * 1000000 + (bmgl - 3634000) * s.satzBis363360) 1000000
    else
      runden (oben * 1000000 + (36336000 - 3634000) * s.satzBis363360 + (bmgl - 36336000) * s.satzDarueber) 1000000

/-- Der Höchstbetrag; in Verbandsklageverfahren auf Abhilfe gilt ab dem 18. Juli 2024 der eigene, nicht valorisierte. `none`: Am
    Tag gab es das Verbandsklageverfahren auf Abhilfe nicht. -/
def deckelBetrag (f : Fassung) (tag : Datum) (s : Satz) (verbandsklageAbhilfe : Bool) : Option Nat :=
  if !verbandsklageAbhilfe then some (betrag f s.hoechst)
  else if Datum.le ⟨2024, 7, 18⟩ tag then some s.hoechstVerbandsklage
  else none

/-- Die Entlohnung eines Schriftsatzes (oder der ersten Stunde einer Tagsatzung) nach der Staffel: Stufe und Zuschläge, höchstens der
    Deckel. `none`: vor der Fassung oder Verbandsklage vor dem 18. Juli 2024.
@key 10002143/anl1/t1/satz2
@key 10002143/anl1/t1/satz4
@key 10002143/anl1/t1/satz7 -/
def ansatz (tag : Datum) (p : Post) (bmgl : Nat) (verbandsklageAbhilfe : Bool) : Option Spanne :=
  match fassungAm tag with
  | none => none
  | some f =>
    match deckelBetrag f tag (satz p) verbandsklageAbhilfe with
    | none => none
    | some c => some ((ansatzOhneDeckel f (satz p) bmgl).deckel c)

/-! ## Ergebnis mit Grund und die Verbandsklage -/

/-- Die Entlohnung einer Leistung. Wo es keinen Betrag gibt, sagt der Konstruktor, warum. -/
inductive Entlohnung where
  | betrag (s : Spanne)
  /-- Vor der gelesenen Fassung (oder bevor es das Verbandsklageverfahren auf Abhilfe gab). -/
  | vorDerFassung
  /-- Der Tarif regelt den Fall nicht. -/
  | nichtGeregelt
  /-- Die Eingabe kann so nicht vorkommen. -/
  | unmoeglich
  /-- Die Leistung fällt unter eine andere Tarifpost. -/
  | andereTarifpost
  deriving DecidableEq, Repr

/-- Ob die Höchstbeträge für Verbandsklagen auf Abhilfe gelten. Die Verbandsklage (§§ 623 ff. ZPO) ist ein Zivilprozess; die
    Anmerkungen gelten dort und in seinen Rechtsmitteln. `none`: Die Eingabe ‚Verbandsklage‘ passt nicht zum Verfahren. -/
def verbandsklagePruefung (zivilprozessOderRechtsmittelDarin verbandsklageAbhilfe : Bool) : Option Bool :=
  if !verbandsklageAbhilfe then some false else if zivilprozessOderRechtsmittelDarin then some true else none

/-! ## Die Staffeln der Tarifposten 5 und 8 -/

/-- TP 5: sechs feste Stufen bis 2 910 Euro, darüber je angefangene 1 450 Euro, höchstens der Deckel.
@key 10002143/anl1/t1/satz1 -/
def ansatzTP5 (tag : Datum) (bmgl : Nat) : Option Nat :=
  (fassungAm tag).map fun f =>
    let stufen := [270, 360, 410, 490, 600, 710]
    let wert :=
      match stufe [7000, 18000, 36000, 73000, 182000, 291000] bmgl with
      | some i => betrag f (stufen.getD i 0)
      | none => betrag f 710 + schritte 291000 bmgl * betrag f 210
    min (betrag f 6960) wert

/-- TP 8 Abs 1: fünf feste Stufen bis 1 820 Euro, bis 20 670 Euro je angefangene 1 450 Euro, bis 21 800 Euro noch ein Zuschlag,
    darüber je angefangene 1 450 Euro ein kleinerer Zuschlag, höchstens der Deckel. Der Betrag gilt je angefangene halbe Stunde.
@key 10002143/anl1/abs1 -/
def ansatzTP8 (tag : Datum) (bmgl : Nat) : Option Nat :=
  (fassungAm tag).map fun f =>
    let a := betrag f 3490
    let z1 := betrag f 730
    let z2 := betrag f 380
    let wert :=
      match stufe [7000, 18000, 36000, 73000, 182000] bmgl with
      | some i => betrag f ([970, 1420, 1890, 2330, 3490].getD i 0)
      | none =>
        if bmgl ≤ 2067000 then a + schritte 182000 bmgl * z1
        else if bmgl ≤ 2180000 then a + 14 * z1
        else a + 14 * z1 + schritte 2180000 bmgl * z2
    min (betrag f 46230) wert

/-! ## Sätze -/

/-- Die Fassungen an den Grenztagen. -/
theorem ratgTarif_fassungsgrenzen :
    fassungAm ⟨2004, 12, 31⟩ = none ∧ fassungAm ⟨2005, 1, 1⟩ = some .text ∧ fassungAm ⟨2007, 12, 31⟩ = some .text ∧
      fassungAm ⟨2008, 1, 1⟩ = some .vo2008 ∧ fassungAm ⟨2015, 12, 31⟩ = some .vo2008 ∧ fassungAm ⟨2016, 1, 1⟩ = some .vo2016 ∧
      fassungAm ⟨2023, 4, 30⟩ = some .vo2016 ∧ fassungAm ⟨2023, 5, 1⟩ = some .vo2023 := by decide +kernel

/-- Die Anlage der Verordnung 2007 (BGBl. II Nr. 379/2007): TP 1, TP 2 I und TP 3 A I, Stufenbeträge, Zuschlag, Höchstbetrag. -/
theorem ratgTarif_anlage2008 :
    (satz .tp1).stufen.map (betrag .vo2008) = [310, 430, 550, 620, 670, 820, 1090, 1190, 1330, 1590, 1970, 2600] ∧
      betrag .vo2008 (satz .tp1).hoechst = 23220 ∧
      (satz .tp2).stufen.map (betrag .vo2008) = [1330, 1970, 2600, 2870, 3250, 3900, 5180, 5840, 6470, 7770, 9680, 12920] ∧
      betrag .vo2008 (satz .tp2).hoechst = 115930 ∧ betrag .vo2008 (satz .tp3A).hoechst = 1545420 := by decide +kernel

/-- Die Anlage der Verordnung 2015 (BGBl. II Nr. 393/2015). -/
theorem ratgTarif_anlage2016 :
    (satz .tp1).stufen.map (betrag .vo2016) = [350, 490, 620, 700, 760, 920, 1230, 1340, 1490, 1790, 2210, 2920] ∧
      (satz .tp3B).stufen.map (betrag .vo2016) = [3640, 5450, 7250, 8000, 9050, 10850, 14480, 16260, 18070, 21680, 27080, 36100] ∧
      betrag .vo2016 (satz .tp1).hoechst = 26010 ∧ betrag .vo2016 (satz .tp3B).hoechst = 2163600 ∧
      betragZeitversaeumnis .vo2016 2410 = 2820 := by decide +kernel

/-- Die Anlage der Verordnung 2023 (BGBl. II Nr. 131/2023): alle Stufen der Tarifposten 1 bis 3 und die Höchstbeträge. -/
theorem ratgTarif_anlage2023 :
    (satz .tp1).stufen.map (betrag .vo2023) = [420, 590, 750, 840, 920, 1110, 1480, 1610, 1790, 2150, 2660, 3510] ∧
      (satz .tp2).stufen.map (betrag .vo2023) =
        [1790, 2660, 3510, 3870, 4370, 5250, 6980, 7860, 8700, 10460, 13020, 17380] ∧
      (satz .tp3A).stufen.map (betrag .vo2023) =
        [3510, 5250, 6980, 7680, 8700, 10460, 13910, 15620, 17380, 20820, 26020, 34660] ∧
      (satz .tp3B).stufen.map (betrag .vo2023) =
        [4370, 6540, 8700, 9600, 10860, 13020, 17380, 19520, 21690, 26020, 32500, 43320] ∧
      (satz .tp3C).stufen.map (betrag .vo2023) =
        [5250, 7860, 10460, 11500, 13020, 15620, 20820, 23440, 26020, 31220, 39000, 51960] ∧
      [Post.tp1, .tp2, .tp3A, .tp3B, .tp3C].map (fun p => betrag .vo2023 (satz p).hoechst) =
        [31220, 155820, 2077060, 2596320, 3115580] ∧
      [Post.tp1, .tp2, .tp3A, .tp3B, .tp3C].map (fun p => betrag .vo2023 (satz p).zuschlag) =
        [420, 1790, 3510, 4370, 5250] := by decide +kernel

/-- Die Zahlen des Gesetzestextes sind für eine Leistung von 2008 bis 2015 zu niedrig: Die Verordnung 2007 hat höhere. -/
theorem ratgTarif_2008_nicht_text :
    ansatz ⟨2010, 6, 1⟩ .tp2 500000 false = some (genau 7770) ∧ ansatz ⟨2007, 6, 1⟩ .tp2 500000 false = some (genau 6960) := by
  decide +kernel

/-- Stufengrenzen: „bis einschließlich“ gehört zur unteren, ein Cent mehr zur nächsten Stufe; über 10 170 Euro beginnt der erste
    Zuschlag mit dem ersten Cent. -/
theorem ratgTarif_grenzen :
    ansatz ⟨2026, 1, 15⟩ .tp2 545000 false = some (genau 10460) ∧ ansatz ⟨2026, 1, 15⟩ .tp2 545001 false = some (genau 13020) ∧
      ansatz ⟨2026, 1, 15⟩ .tp2 1017000 false = some (genau 17380) ∧
      ansatz ⟨2026, 1, 15⟩ .tp2 1017001 false = some (genau 19170) ∧
      ansatz ⟨2026, 1, 15⟩ .tp2 1162000 false = some (genau 19170) ∧
      ansatz ⟨2026, 1, 15⟩ .tp2 1162001 false = some (genau 20960) ∧
      ansatz ⟨2026, 1, 15⟩ .tp2 3482000 false = some (genau 47810) ∧
      ansatz ⟨2026, 1, 15⟩ .tp2 3482001 false = some (genau 49600) ∧
      ansatz ⟨2026, 1, 15⟩ .tp2 3634000 false = some (genau 49600) := by decide +kernel

/-- Über 36 340 Euro wird vom Mehrbetrag gerechnet und gerundet; 100 000 Euro Grundlage: TP 3 A = 1 042,10 Euro. -/
theorem ratgTarif_mehrbetrag :
    ansatz ⟨2026, 1, 15⟩ .tp3A 10000000 false = some (genau 104210) := by decide +kernel

/-- Die Verbandsklage-Deckel gelten erst seit 18. Juli 2024 und werden nicht valorisiert. -/
theorem ratgTarif_verbandsklage_deckel :
    ansatz ⟨2024, 7, 17⟩ .tp1 10000000000 true = none ∧
      ansatz ⟨2024, 7, 18⟩ .tp1 10000000000 true = some (genau 22520) ∧
      ansatz ⟨2026, 1, 1⟩ .tp2 10000000000 true = some (genau 106870) := by decide +kernel

/-- TP 5 und TP 8 an den Stufengrenzen. -/
theorem ratgTarif_tp5_tp8 :
    ansatzTP5 ⟨2026, 1, 15⟩ 7000 = some 420 ∧ ansatzTP5 ⟨2026, 1, 15⟩ 291000 = some 1080 ∧
      ansatzTP5 ⟨2026, 1, 15⟩ 291001 = some 1410 ∧ ansatzTP8 ⟨2026, 1, 15⟩ 182000 = some 5250 ∧
      ansatzTP8 ⟨2026, 1, 15⟩ 182001 = some 6360 ∧ ansatzTP8 ⟨2026, 1, 15⟩ 2067000 = some 19680 ∧
      ansatzTP8 ⟨2026, 1, 15⟩ 2067001 = some 20790 ∧ ansatzTP8 ⟨2026, 1, 15⟩ 2180000 = some 20790 ∧
      ansatzTP8 ⟨2026, 1, 15⟩ 2180001 = some 21380 ∧ ansatzTP8 ⟨2026, 1, 15⟩ 1000000000 = some 69290 ∧
      ansatzTP5 ⟨2026, 1, 15⟩ 1000000000 = some 10460 := by decide +kernel

/-- Bei genau 5 Cent ist die Richtung offen; die Spanne trägt beide. -/
theorem ratgTarif_runden_halb : runden 895 1 = ⟨890, 900⟩ ∧ runden 896 1 = genau 900 ∧ runden 894 1 = genau 890 := by
  decide +kernel

/-- Die ganzzahlige Rundung stimmt mit `Geltung.ratgRunden` überein, an Werten beiderseits der Mitte und genau in ihr. -/
theorem ratgTarif_runden_wie_geltung :
    ratgRunden 1234 = some 1230 ∧ runden 1234 1 = genau 1230 ∧ ratgRunden 1236 = some 1240 ∧ runden 1236 1 = genau 1240 ∧
      ratgRunden 1235 = none ∧ runden 1235 1 = ⟨1230, 1240⟩ ∧ ratgRunden (12349 / 10) = some 1230 ∧
      runden 12349 10 = genau 1230 := by decide +kernel

/-- Die festen Stufen sind in jeder Fassung nach oben geordnet, und am Ansatz selbst kostet ein Cent mehr an jeder Stufen- und
    Zuschlagsgrenze nie weniger (Stand 2026). -/
theorem ratgTarif_monoton_stufen (p : Post) :
    ((satz p).stufen.map (betrag .vo2023)).Pairwise (· ≤ ·) ∧ ((satz p).stufen.map (betrag .text)).Pairwise (· ≤ ·) ∧
      (grenzen ++ [3482000, 3634000, 36336000]).map
          (fun g => decide ((ansatzOhneDeckel .vo2023 (satz p) g).oben ≤ (ansatzOhneDeckel .vo2023 (satz p) (g + 1)).unten)) =
        List.replicate 15 true := by
  cases p <;> decide +kernel

/-- Die Gegenprobe zu OGH 8 Ob 32/26b (TP 3 C, 55 045,34 Euro) und zum Urteil erster Instanz in OLG Innsbruck 2R70/25y. -/
theorem ratgTarif_gegenprobe :
    ansatz ⟨2026, 3, 24⟩ .tp3C 5504534 false = some (genau 149270) ∧
      ansatz ⟨2023, 9, 15⟩ .tp3A 2653103 false = some (genau 76780) ∧
      ansatz ⟨2023, 5, 3⟩ .tp3C 4080055 false = some (genau 147130) ∧
      ansatz ⟨2022, 6, 1⟩ .tp3B 385800 false = some (genau 21680) ∧
      ansatz ⟨2022, 7, 8⟩ .tp3B 4492335 false = some (genau 102690) ∧
      ansatz ⟨2021, 1, 8⟩ .tp3A 5379935 false = some (genau 83190) ∧
      ansatz ⟨2021, 2, 8⟩ .tp2 5379935 false = some (genau 42170) := by decide +kernel

/-- Die Grundzahlen der Anlage 1 je Tarifpost: Stufenbeträge, Zuschlag je 1 450 Euro, Promillesätze (in Millionsteln), Höchstbeträge. -/
theorem ratgTarif_grundzahlen :
    grenzen = [4000, 7000, 11000, 18000, 36000, 73000, 109000, 182000, 363000, 545000, 727000, 1017000] ∧
      (satz .tp1).stufen = [270, 380, 490, 550, 600, 730, 970, 1060, 1190, 1420, 1760, 2330] ∧ ((satz .tp1).zuschlag, (satz .tp1).satzBis363360, (satz .tp1).satzDarueber, (satz .tp1).hoechst, (satz .tp1).hoechstVerbandsklage) = (270, 100, 50, 20820, 22520) ∧
      (satz .tp2).stufen = [1190, 1760, 2330, 2570, 2910, 3490, 4640, 5230, 5800, 6960, 8680, 11580] ∧ ((satz .tp2).zuschlag, (satz .tp2).satzBis363360, (satz .tp2).satzDarueber, (satz .tp2).hoechst, (satz .tp2).hoechstVerbandsklage) = (1190, 500, 250, 103970, 106870) ∧
      (satz .tp3A).stufen = [2330, 3490, 4640, 5120, 5800, 6960, 9270, 10410, 11580, 13890, 17350, 23120] ∧ ((satz .tp3A).zuschlag, (satz .tp3A).satzBis363360, (satz .tp3A).satzDarueber, (satz .tp3A).hoechst, (satz .tp3A).hoechstVerbandsklage) = (2330, 1000, 500, 1386020, 212370) ∧
      (satz .tp3B).stufen = [2910, 4350, 5800, 6400, 7240, 8680, 11580, 13010, 14460, 17350, 21670, 28900] ∧ ((satz .tp3B).zuschlag, (satz .tp3B).satzBis363360, (satz .tp3B).satzDarueber, (satz .tp3B).hoechst, (satz .tp3B).hoechstVerbandsklage) = (2910, 1250, 625, 1732530, 265150) ∧
      (satz .tp3C).stufen = [3490, 5230, 6960, 7660, 8680, 10410, 13890, 15630, 17350, 20820, 26010, 34670] ∧ ((satz .tp3C).zuschlag, (satz .tp3C).satzBis363360, (satz .tp3C).satzDarueber, (satz .tp3C).hoechst, (satz .tp3C).hoechstVerbandsklage) = (3490, 1500, 750, 2079040, 318260) := by decide

/-- Jede Stufe an ihrer Grenze (Stand 2026): in Cent je Tarifpost 1, 2, 3 A, 3 B, 3 C; „bis einschließlich“ zählt nach unten. -/
theorem ratgTarif_alle_grenzen :
    ([4000, 4001, 7000, 7001, 11000, 11001, 18000, 18001, 36000, 36001, 73000, 73001, 109000, 109001, 182000, 182001, 363000, 363001,
        545000, 545001, 727000, 727001, 1017000, 1017001].map fun b =>
      [Post.tp1, .tp2, .tp3A, .tp3B, .tp3C].map fun p => (ansatz ⟨2026, 1, 15⟩ p b false).map (·.unten)) =
      [[some 420, some 1790, some 3510, some 4370, some 5250],
        [some 590, some 2660, some 5250, some 6540, some 7860],
        [some 590, some 2660, some 5250, some 6540, some 7860],
        [some 750, some 3510, some 6980, some 8700, some 10460],
        [some 750, some 3510, some 6980, some 8700, some 10460],
        [some 840, some 3870, some 7680, some 9600, some 11500],
        [some 840, some 3870, some 7680, some 9600, some 11500],
        [some 920, some 4370, some 8700, some 10860, some 13020],
        [some 920, some 4370, some 8700, some 10860, some 13020],
        [some 1110, some 5250, some 10460, some 13020, some 15620],
        [some 1110, some 5250, some 10460, some 13020, some 15620],
        [some 1480, some 6980, some 13910, some 17380, some 20820],
        [some 1480, some 6980, some 13910, some 17380, some 20820],
        [some 1610, some 7860, some 15620, some 19520, some 23440],
        [some 1610, some 7860, some 15620, some 19520, some 23440],
        [some 1790, some 8700, some 17380, some 21690, some 26020],
        [some 1790, some 8700, some 17380, some 21690, some 26020],
        [some 2150, some 10460, some 20820, some 26020, some 31220],
        [some 2150, some 10460, some 20820, some 26020, some 31220],
        [some 2660, some 13020, some 26020, some 32500, some 39000],
        [some 2660, some 13020, some 26020, some 32500, some 39000],
        [some 3510, some 17380, some 34660, some 43320, some 51960],
        [some 3510, some 17380, some 34660, some 43320, some 51960],
        [some 3930, some 19170, some 38170, some 47690, some 57210]] := by decide +kernel

/-- Über den festen Stufen, an den Grenzen 34 820, 36 340 und 363 360 Euro: ohne Höchstbetrag (Stand 2026). -/
theorem ratgTarif_oberhalb :
    ([Post.tp1, .tp2, .tp3A, .tp3B, .tp3C].map fun p =>
      [1017001, 3482000, 3482001, 3634000, 3634001, 36336000, 36336001, 100000000].map fun b =>
        let s := ansatzOhneDeckel .vo2023 (satz p) b; (s.unten, s.oben)) =
      [[(3930, 3930), (10650, 10650), (11070, 11070), (11070, 11070), (11070, 11070), (14340, 14340), (14340, 14340), (17520, 17520)],
        [(19170, 19170), (47810, 47810), (49600, 49600), (49600, 49600), (49600, 49600), (65950, 65950), (65950, 65950), (81870, 81870)],
        [(38170, 38170), (94330, 94330), (97840, 97840), (97840, 97840), (97840, 97840), (130540, 130540), (130540, 130540), (162370, 162370)],
        [(47690, 47690), (117610, 117610), (121980, 121980), (121980, 121980), (121980, 121980), (162860, 162860), (162860, 162860), (202650, 202650)],
        [(57210, 57210), (141210, 141210), (146460, 146460), (146460, 146460), (146460, 146460), (195510, 195510), (195510, 195510), (243260, 243260)]] := by decide +kernel

/-- TP 5 und TP 8 an allen Grenzen, mit den Höchstbeträgen; vor 2005 nichts. -/
theorem ratgTarif_tp5_tp8_alle :
    ([7000, 7001, 18000, 18001, 36000, 36001, 73000, 73001, 182000, 182001, 291000, 291001, 292450, 292451].map fun b =>
        ansatzTP5 ⟨2026, 1, 15⟩ b) =
      [some 420, some 560, some 560, some 630, some 630, some 750, some 750, some 920, some 920, some 1080, some 1080, some 1410,
        some 1410, some 1410] ∧
    ([7000, 7001, 18000, 18001, 36000, 36001, 73000, 73001, 182000, 182001, 183450, 183451, 2067000, 2067001, 2180000, 2180001,
        2181450, 2181451].map fun b => ansatzTP8 ⟨2026, 1, 15⟩ b) =
      [some 1480, some 2150, some 2150, some 2850, some 2850, some 3510, some 3510, some 5250, some 5250, some 6360, some 6360,
        some 6360, some 19680, some 20790, some 20790, some 21380, some 21380, some 21380] ∧
    (ansatzTP5 ⟨2026, 1, 15⟩ 100000000000, ansatzTP8 ⟨2026, 1, 15⟩ 100000000000, ansatzTP5 ⟨2004, 1, 1⟩ 1,
      ansatzTP8 ⟨2004, 1, 1⟩ 1) = (some 10460, some 69290, none, none) := by decide +kernel

/-- Zeitversäumnis (24,10 Euro Grundzahl) in den vier Fassungen. -/
theorem ratgTarif_zeitversaeumnis :
    ([Fassung.text, .vo2008, .vo2016, .vo2023].map fun f => (betragZeitversaeumnis f 2410, betragZeitversaeumnis f 2415)) =
      [(2410, 2415), (2510, 2520), (2820, 2830), (3390, 3400)] := by decide +kernel

/-- Rundung und Spannen: genau 5 Cent beide Richtungen, sonst zur Nächsten; Summe, Vielfaches und Hülle wirken je Lesart. -/
theorem ratgTarif_spannen :
    runden 95 1 = ⟨90, 100⟩ ∧ runden 105 1 = ⟨100, 110⟩ ∧ runden 1005 100 = genau 10 ∧
      (⟨10, 20⟩ : Spanne).plus ⟨1, 2⟩ = ⟨11, 22⟩ ∧ (⟨10, 20⟩ : Spanne).mal 3 = ⟨30, 60⟩ ∧
      (⟨10, 20⟩ : Spanne).huelle ⟨5, 15⟩ = ⟨5, 20⟩ ∧ (⟨10, 20⟩ : Spanne).deckel 15 = ⟨10, 15⟩ ∧
      (⟨190, 210⟩ : Spanne).anteil 1 2 = ⟨90, 110⟩ := by decide +kernel

/-- TP 2 und TP 3 A in den Zahlen des Gesetzestextes (Leistung 2006): die Grenzen der Zuschläge und Promillesätze, auch genau in
    der Mitte zwischen zwei 10-Cent-Beträgen. -/
theorem ratgTarif_textzahlen :
    ansatz ⟨2006, 1, 1⟩ .tp2 3482000 false = some (genau 31810) ∧
      ansatz ⟨2006, 1, 1⟩ .tp2 3482001 false = some (genau 33000) ∧
      ansatz ⟨2006, 1, 1⟩ .tp2 3634000 false = some (genau 33000) ∧
      ansatz ⟨2006, 1, 1⟩ .tp2 3634001 false = some (genau 33000) ∧
      ansatz ⟨2006, 1, 1⟩ .tp2 3644000 false = some ⟨33000, 33010⟩ ∧
      ansatz ⟨2006, 1, 1⟩ .tp2 36336000 false = some (genau 49350) ∧
      ansatz ⟨2006, 1, 1⟩ .tp2 36336001 false = some (genau 49350) ∧
      ansatz ⟨2006, 1, 1⟩ .tp2 36352000 false = some ⟨49350, 49360⟩ ∧
      ansatz ⟨2006, 1, 1⟩ .tp2 50000000 false = some (genau 52770) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 3482000 false = some (genau 62730) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 3482001 false = some (genau 65060) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 3634000 false = some (genau 65060) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 3634001 false = some (genau 65060) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 3644000 false = some (genau 65070) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 36336000 false = some (genau 97760) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 36336001 false = some (genau 97760) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 36352000 false = some (genau 97770) ∧
      ansatz ⟨2006, 1, 1⟩ .tp3A 50000000 false = some (genau 104590) := by
  decide +kernel

/-- TP 5 und TP 8 in den Zahlen des Gesetzestextes (Leistung 2006), an jeder Stufengrenze. -/
theorem ratgTarif_tp5_tp8_textzahlen :
    ansatzTP5 ⟨2006, 1, 1⟩ 1 = some 270 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 7000 = some 270 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 7001 = some 360 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 18000 = some 360 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 18001 = some 410 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 36000 = some 410 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 36001 = some 490 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 73000 = some 490 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 73001 = some 600 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 182000 = some 600 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 182001 = some 710 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 291000 = some 710 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 291001 = some 920 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 436000 = some 920 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 436001 = some 1130 ∧
      ansatzTP5 ⟨2006, 1, 1⟩ 1000000000 = some 6960 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 1 = some 970 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 7000 = some 970 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 7001 = some 1420 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 18000 = some 1420 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 18001 = some 1890 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 36000 = some 1890 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 36001 = some 2330 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 73000 = some 2330 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 73001 = some 3490 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 182000 = some 3490 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 182001 = some 4220 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 327000 = some 4220 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 327001 = some 4950 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 2067000 = some 12980 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 2067001 = some 13710 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 2180000 = some 13710 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 2180001 = some 14090 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 2325000 = some 14090 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 2325001 = some 14470 ∧
      ansatzTP8 ⟨2006, 1, 1⟩ 1000000000 = some 46230 := by
  decide +kernel

/-- Zeitversäumnis (4 vH statt 11,5 vH im Jahr 2008), der Bruchteil eines Betrags, die Rundung knapp über der Mitte und der
    Höchstbetrag an einer sehr großen Grundlage. -/
theorem ratgTarif_rechenschritte :
    betragZeitversaeumnis .text 100000 = 100000 ∧
      betragZeitversaeumnis .vo2008 100000 = 104000 ∧
      betragZeitversaeumnis .vo2016 100000 = 116480 ∧
      betragZeitversaeumnis .vo2023 100000 = 139780 ∧
      betragZeitversaeumnis .text 10000 = 10000 ∧
      betragZeitversaeumnis .vo2008 10000 = 10400 ∧
      betragZeitversaeumnis .vo2016 10000 = 11650 ∧
      betragZeitversaeumnis .vo2023 10000 = 13980 ∧
      betragZeitversaeumnis .text 2410 = 2410 ∧
      betragZeitversaeumnis .vo2008 2410 = 2510 ∧
      betragZeitversaeumnis .vo2016 2410 = 2820 ∧
      betragZeitversaeumnis .vo2023 2410 = 3390 ∧
      (genau 1000).huelle (genau 2000) = ⟨1000, 2000⟩ ∧ (⟨1000, 2000⟩ : Spanne).anteil 4 10 = ⟨400, 800⟩ ∧
      runden 31 2 = genau 20 ∧ ansatz ⟨2026, 1, 1⟩ .tp1 10000000000 false = some (genau 31220) := by
  decide +kernel

end AustrianLawLean.RATG.Tariftabelle
