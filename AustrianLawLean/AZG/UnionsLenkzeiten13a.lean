import AustrianLawLean.AZG.Fahrzeuge13
import AustrianLawLean.AZG.SonstigeFahrzeuge14a

/-!
# Lenk- und Ruhezeiten der VO-Fahrzeuge (§ 13a Abs 2 und 3 AZG, VO (EG) Nr. 561/2006)

Fassung: konsolidierte Fassung der Verordnung (EG) Nr. 561/2006 vom 31. Dezember 2024 (CELEX `02006R0561-20241231`, Amt für
Veröffentlichungen der EU), abgerufen am 27. Dezember 2026; sie enthält die Änderungen durch die Verordnungen (EU) 2020/1054 und
2024/1258. § 13a AZG: RIS, geltende Fassung, CC BY 4.0, AZG (Gesetzesnummer `10008238`). Gerechnet wird nur diese Fassung. Die
Funktionen zur Verordnung haben kein Datum (außer beim Wochenruheausgleich) und rechnen auch für frühere Tage die geltende Fassung; ob sie
am Tag des Sachverhalts galt, muss der Aufrufer prüfen.

Für Lenker von VO-Fahrzeugen (§ 13 Abs 1 Z 2 AZG, `AZG.Fahrzeuge13`) gelten anstelle der §§ 14a bis 15d die Art 4 bis 12 der Verordnung.

Zitate (aus der Verordnung):
‚Die tägliche Lenkzeit darf 9 Stunden nicht überschreiten.‘ (Art 6 Abs 1)
‚Die tägliche Lenkzeit darf jedoch höchstens zweimal in der Woche auf höchstens 10 Stunden verlängert werden.‘ (Art 6 Abs 1)
‚Die summierte Gesamtlenkzeit während zweier aufeinander folgender Wochen darf 90 Stunden nicht überschreiten.‘ (Art 6 Abs 3)
‚Nach einer Lenkdauer von viereinhalb Stunden hat ein Fahrer eine ununterbrochene Fahrtunterbrechung von wenigstens 45 Minuten einzulegen, sofern er keine Ruhezeit einlegt.‘ (Art 7)
‚Der Fahrer darf zwischen zwei wöchentlichen Ruhezeiten höchstens drei reduzierte tägliche Ruhezeiten einlegen.‘ (Art 8 Abs 4)
‚Verkehrsunternehmen dürfen beschäftigten oder ihnen zur Verfügung gestellten Fahrern keine Zahlungen in Abhängigkeit von der zurückgelegten Strecke, der Schnelligkeit der Auslieferung und/oder der Menge der beförderten Güter leisten, auch nicht in Form von Prämien oder Lohnzuschlägen, falls diese Zahlungen geeignet sind, die Sicherheit im Straßenverkehr zu gefährden, und/oder zu Verstößen gegen diese Verordnung verleiten.‘ (Art 10 Abs 1)

## Rechtsprechung

Zur Verordnung wurde am 27. Dezember 2026 keine Entscheidung des EuGH gelesen. Die österreichische Rechtsprechung zu Lenkpausen ist
bei `AZG.SonstigeFahrzeuge14a` und zur Einsatzzeit bei `AZG.EinsatzUndKontrolle16` erfasst.

## Spannungen

### Zwei Unterbrechungen im Gelegenheitsverkehr
**Art:** Unionsrecht
Nach Art 7 kann die Unterbrechung im Personengelegenheitsverkehr auch durch zwei Unterbrechungen von jeweils mindestens 15 Minuten
ersetzt werden. Ob zusammen 45 Minuten nötig bleiben, sagt der Satz nicht. Zwei Teile mit zusammen mindestens 45 Minuten genügen nach
beiden Lesarten; bei weniger ist das Ergebnis offen (`AZG.UnionsLenkzeiten13a.azg_vo_gelegenheit_offen`).

### Verordnung und AZG: verschiedene Grundregeln
**Art:** Unionsrecht
Für VO-Fahrzeuge gelten neun Stunden Lenkzeit am Tag und 45 Minuten Unterbrechung nach viereinhalb Stunden. Für sonstige Fahrzeuge sind
es nach dem AZG ohne Kollektivvertrag acht Stunden und 30 Minuten nach vier Stunden (`AZG.SonstigeFahrzeuge14a`). Wer ein
Fahrzeug an der Gewichtsgrenze lenkt, muss zuerst klären, welche Regel gilt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 7 letzter Unterabsatz erlaubt ‚eine Fahrtunterbrechung von 45 Minuten‘ im fahrenden Fahrzeug. Ob auch Teile von 15 oder 30
  Minuten neben dem Lenkenden zählen, sagt er nicht; dann ist das Ergebnis offen.

## Befunde

* **Befund:** VO-Fahrzeuge: 9 Stunden Lenkzeit am Tag, zweimal wöchentlich 10, 56 in der Woche, 90 in zwei Wochen
  (`azg_vo_lenkzeit`).
* **Befund:** Nach viereinhalb Stunden 45 Minuten Unterbrechung, auch als 15 und dann 30 Minuten (`azg_vo_pausen`).
* **Befund:** Die Wochenruhe muss spätestens nach sechsmal 24 Stunden beginnen; sonst hilft auch die richtige Ruhedauer nicht
  (`azg_vo_wochenruhe_spaetestens`).

**Annahmen:** Zeiten in Minuten. `taeglicheRuhe` bekommt die Blöcke, die in das 24-Stunden-Fenster des Art 8 Abs 2 fallen.

## Nicht modelliert

* Art 3 (Ausnahmen) wird bei der Einordnung als Vorfrage eingegeben (`AZG.Fahrzeuge13`).
* Art 12 erster Unterabsatz (Abweichen, um einen geeigneten Halteplatz zu erreichen, samt handschriftlichem Vermerk). Für sonstige
  Fahrzeuge rechnet `AZG.SonstigeFahrzeuge14a.abweichungHalteplatz` die ähnliche Regel des § 15d.
* Art 8 Abs 2a (25 Stunden bei Gelegenheitsdiensten), Abs 6a (zwölf Tage), Abs 8 und 8a (Ruhe außerhalb des Fahrzeugs, Rückkehr zur
  Betriebsstätte oder zum Wohnsitz), Abs 9 und 10, Art 9 Abs 2 und 3, Art 13, der Vierwochenzeitraum des Art 8 Abs 6 im
  grenzüberschreitenden Güterverkehr und die Entsendung von Fahrern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13a AZG, VO (EG) 561/2006 Art 4, 6 bis 10, 12 | `azg_vo_lenkzeit`, `azg_vo_pausen`, `azg_vo_ruhezeit`, `azg_vo_gelegenheit_offen`, `azg_vo_wochenruhe_spaetestens`

set_option autoImplicit false

namespace AustrianLawLean.AZG.UnionsLenkzeiten13a

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open SonstigeFahrzeuge14a (Abschnitt Massstab Wochenruhe)
open Fahrzeuge13 (Einordnung)

/-! ## Lenkzeit (Art 6) -/

/-- Art 6 Abs 1: tägliche Lenkzeit. `zehnerTage`: Tage dieser Woche davor mit mehr als neun Stunden. -/
def tagLenkzeit (minuten zehnerTage : Nat) : Bool :=
  decide (minuten ≤ 540) || (decide (minuten ≤ 600) && decide (zehnerTage < 2))

/-- Art 6 Abs 2 und 3: 56 Stunden je Woche, 90 in zwei Wochen. Die Höchstarbeitszeit (§ 13b AZG) ist daneben zu prüfen. -/
def zweiWochenLenkzeit (erste zweite : Nat) : Bool :=
  decide (erste ≤ 3360) && decide (zweite ≤ 3360) && decide (erste + zweite ≤ 5400)

/-! ## Unterbrechung (Art 7) -/

/-- Art 7 Abs 3: Beim Mehrfahrerbetrieb zählt das Mitfahren ohne Unterstützung des Lenkenden als Unterbrechung, nur als ganze 45
    Minuten; sonst gar nicht. -/
def unterbrechungen (mehrfahrerOhneUnterstuetzung : Bool) (fahrt : List Abschnitt) : List Abschnitt :=
  fahrt.map (fun a => match a with
    | .mitfahren n => if mehrfahrerOhneUnterstuetzung && decide (45 ≤ n) then .pause n else .andereArbeit n
    | x => x)

/-- Weite Lesart zu Art 7 letzter Unterabsatz: Im Mehrfahrerbetrieb zählt jedes Mitfahren ohne Unterstützung. -/
def unterbrechungenMoeglich (mehrfahrerOhneUnterstuetzung : Bool) (fahrt : List Abschnitt) : List Abschnitt :=
  fahrt.map (fun a => match a with
    | .mitfahren n => if mehrfahrerOhneUnterstuetzung then .pause n else .andereArbeit n
    | x => x)

/-- Zwei Teile, die zusammen mindestens 45 Minuten ergeben. -/
def zweiMitSumme45 : List Nat → Bool
  | [] => false
  | a :: r => r.any (fun b => decide (45 ≤ a + b)) || zweiMitSumme45 r

/-- Art 7: 45 Minuten oder 15 und dann 30; im Personengelegenheitsverkehr auch zwei Unterbrechungen von je mindestens 15 Minuten
    (mit zusammen 45 Minuten sicher, mit weniger offen). Im Mehrfahrerbetrieb zählt kürzeres Mitfahren als 45 Minuten nur nach einer
    weiten Lesart (offen). -/
def pausen (gelegenheitsverkehr mehrfahrerOhneUnterstuetzung : Bool) (fahrt : List Abschnitt) : Wertung :=
  if SonstigeFahrzeuge14a.pausenOk 270 15
      (fun t => SonstigeFahrzeuge14a.genuegtArt7 t || (gelegenheitsverkehr && zweiMitSumme45 t))
      (unterbrechungen mehrfahrerOhneUnterstuetzung fahrt) then .ja
  else if SonstigeFahrzeuge14a.pausenOk 270 15
      (fun t => SonstigeFahrzeuge14a.genuegtArt7 t || (gelegenheitsverkehr && SonstigeFahrzeuge14a.vollOderZwei t))
      (unterbrechungenMoeglich mehrfahrerOhneUnterstuetzung fahrt) then .offen
  else .nein

/-! ## Ruhezeit (Art 4, 8, 9) -/

inductive Ruheart where
  | regelmaessig
  | reduziert
  | zuKurz
  deriving DecidableEq, Repr

/-- Art 4 lit g und Art 8 Abs 2: tägliche Ruhezeit aus den Blöcken im 24-Stunden-Fenster: ab elf Stunden oder zuerst mindestens drei
    und dann mindestens neun regelmäßig; ab neun reduziert. -/
def taeglicheRuhe (bloecke : List Nat) : Ruheart :=
  let dreiDannNeun : List Nat → Bool := fun l => match l with
    | a :: r => decide (180 ≤ a) && r.any (fun b => decide (540 ≤ b))
    | [] => false
  if bloecke.any (fun b => decide (660 ≤ b)) || dreiDannNeun bloecke then .regelmaessig
  else if bloecke.any (fun b => decide (540 ≤ b)) then .reduziert
  else .zuKurz

/-- Art 8 Abs 4: höchstens drei reduzierte tägliche Ruhezeiten zwischen zwei wöchentlichen. `bisher`: davor. -/
def reduzierteErlaubt (bisher : Nat) : Bool := decide (bisher < 3)

/-- Art 8 Abs 5: Mehrfahrerbetrieb: binnen 30 Stunden eine Ruhezeit von mindestens neun Stunden. `ruheEnde` in Minuten nach Ende
    der vorigen Ruhezeit. -/
def mehrfahrerRuhe (dauer ruheEnde : Nat) : Bool := decide (540 ≤ dauer) && decide (ruheEnde ≤ 1800)

/-- Art 8 Abs 6 Unterabsatz 2: Die Wochenruhe beginnt spätestens am Ende von sechs 24-Stunden-Zeiträumen nach der vorigen.
    `abstand`: Minuten vom Ende der vorigen bis zum Beginn der nächsten. -/
def wochenruheRechtzeitig (abstand : Nat) : Bool := decide (abstand ≤ 6 * 1440)

/-- Art 8 Abs 6: in zwei Wochen zwei regelmäßige oder eine regelmäßige und eine reduzierte von mindestens 24 Stunden, jede spätestens
    nach sechs 24-Stunden-Zeiträumen. Zwei reduzierte sind nur im grenzüberschreitenden Güterverkehr außerhalb des
    Niederlassungsstaates und über vier Wochen möglich (nicht modelliert: offen). `laengsterAbstand`: längste Spanne in Minuten vom Ende
    einer Wochenruhe bis zum Beginn der nächsten; `gelegenheitsdienst`: ein einzelner Gelegenheitsdienst im Personenverkehr, für den
    Abs 6a eine Verschiebung erlaubt (Voraussetzungen nicht modelliert: offen). Minuten. -/
def zweiWochenRuhe (erste zweite laengsterAbstand : Nat) (grenzueberschreitendeGueterAusland gelegenheitsdienst : Bool) : Wertung :=
  let dauern : Wertung :=
    if erste < 1440 || zweite < 1440 then .nein
    else if 2700 ≤ erste || 2700 ≤ zweite then .ja
    else if grenzueberschreitendeGueterAusland then .offen
    else .nein
  .und dauern (if wochenruheRechtzeitig laengsterAbstand then .ja else if gelegenheitsdienst then .offen else .nein)

/-- Art 8 Abs 6b und 7: Ausgleich der Reduzierung bis zum Ende der dritten Woche, angehängt an eine Ruhezeit von mindestens neun
    Stunden (dieselbe Frist wie § 15d Abs 3 AZG). -/
def wochenruheAusgleich (tag ausgleichTag : Datum) (reduzierung ausgleich anhaengendeRuhe : Nat) : Bool :=
  SonstigeFahrzeuge14a.ausgleichRechtzeitig tag ausgleichTag reduzierung ausgleich (decide (540 ≤ anhaengendeRuhe))

inductive Faehrruhe where
  | regelmaessigTaeglich
  | reduziertWoechentlich
  | regelmaessigWoechentlich
  deriving DecidableEq, Repr

/-- Art 9 Abs 1: auf Fähre oder Bahn höchstens zwei Unterbrechungen, zusammen höchstens eine Stunde, mit Schlafgelegenheit;
    die regelmäßige wöchentliche Ruhezeit nur bei geplanter Reise ab acht Stunden mit Schlafkabine. -/
def faehreRuhe (art : Faehrruhe) (dauern : List Nat) (schlafgelegenheit kabine : Bool) (reiseMinuten : Nat) : Bool :=
  decide (dauern.length ≤ 2) && decide (dauern.foldl (· + ·) 0 ≤ 60) && schlafgelegenheit &&
    (match art with
     | .regelmaessigWoechentlich => decide (480 ≤ reiseMinuten) && kabine
     | _ => true)

/-! ## Entgelt und Abweichung (Art 10, 12; §§ 15c, 15d AZG) -/

/-- Das Entlohnungsverbot: VO-Fahrzeuge nach Art 10 Abs 1 der VO, sonstige nach § 15c AZG, mit derselben Abwägung. Beim
    Oberleitungsbus und bei offener Einordnung offen. -/
def entgeltVerbot (e : Einordnung) (m : Massstab) (geeignet : Wertung) : Wertung :=
  match e with
  | .voFahrzeug | .sonstiges => SonstigeFahrzeuge14a.verboten15c m geeignet
  | _ => .offen

/-- Art 12: höchste Überschreitung in Minuten, um Betriebsstätte oder Wohnsitz zu erreichen (wie § 15d Abs 3 AZG). -/
def zusatzMinuten (bedingung : Wertung) (ziel : Wochenruhe) (pause30Davor : Bool) : Option Nat :=
  SonstigeFahrzeuge14a.zusatzMinuten bedingung ziel pause30Davor

/-! ## Welche Lenkpause gilt (§§ 13a, 15, 15a AZG, Art 7 VO) -/

inductive Pausenregel where
  /-- VO: nach 4½ Stunden 45 Minuten, auch als 15 und dann 30. -/
  | unionsrecht
  /-- § 15a Abs 4: regionaler Linienverkehr, nach 4½ Stunden 45 Minuten; der Kollektivvertrag kann anders teilen. -/
  | linie
  /-- § 15 Abs 1a: der Kollektivvertrag lässt die Unterbrechung nach Art 7 VO zu. -/
  | kollektivvertrag
  /-- § 15 Abs 1: nach vier Stunden 30 Minuten. -/
  | grundfall
  /-- § 13a Abs 4: Oberleitungsbus, Abschnitt 4 gilt nicht. -/
  | oberleitungsbus
  | offen
  deriving DecidableEq, Repr

/-- @key p13a/abs2
    @key p13a/abs3 -/
def lenkpauseRegel (e : Einordnung) (regionaleLinie kvErlaubtArt7 : Bool) : Pausenregel :=
  match e with
  | .voFahrzeug => .unionsrecht
  | .sonstiges => if regionaleLinie then .linie else if kvErlaubtArt7 then .kollektivvertrag else .grundfall
  | .oberleitungsbus => .oberleitungsbus
  | .offen => .offen

/-- Höchste Lenkzeit vor der Unterbrechung und ihre Mindestdauer in Minuten. -/
def Pausenregel.werte : Pausenregel → Option (Nat × Nat)
  | .unionsrecht | .linie | .kollektivvertrag => some (270, 45)
  | .grundfall => some (240, 30)
  | .oberleitungsbus | .offen => none

/-! ## Sätze -/

/-- Befund (Art 6): 9 Stunden, zweimal 10, 56 und 90. -/
theorem azg_vo_lenkzeit :
    tagLenkzeit 540 5 = true ∧ tagLenkzeit 541 1 = true ∧ tagLenkzeit 541 2 = false ∧ tagLenkzeit 601 0 = false ∧
    zweiWochenLenkzeit 3360 2040 = true ∧ zweiWochenLenkzeit 3361 0 = false ∧ zweiWochenLenkzeit 0 3361 = false ∧
    zweiWochenLenkzeit 2701 2700 = false := by
  decide

/-- Befund (Art 7): 45 Minuten oder 15 dann 30; die Reihenfolge zählt; Mitfahren nur im Mehrfahrerbetrieb. -/
theorem azg_vo_pausen :
    pausen false false [.lenken 270, .pause 45, .lenken 270] = .ja ∧
    pausen false false [.lenken 120, .pause 15, .lenken 150, .pause 30, .lenken 270] = .ja ∧
    pausen false false [.lenken 120, .pause 30, .lenken 150, .pause 15, .lenken 1] = .nein ∧
    pausen false false [.lenken 270, .pause 44, .lenken 1] = .nein ∧ pausen false false [.lenken 271] = .nein ∧
    pausen false true [.lenken 270, .mitfahren 45, .lenken 100] = .ja ∧
    pausen false false [.lenken 270, .mitfahren 45, .lenken 100] = .nein ∧
    pausen false true [.lenken 270, .mitfahren 44, .lenken 100] = .nein ∧
    pausen false true [.lenken 135, .mitfahren 15, .lenken 135, .mitfahren 30, .lenken 1] = .offen ∧
    pausen false false [.lenken 135, .mitfahren 15, .lenken 135, .mitfahren 30, .lenken 1] = .nein := by
  decide

/-- Art 7 im Gelegenheitsverkehr: zwei Unterbrechungen mit zusammen 45 Minuten genügen, mit weniger ist es offen. -/
theorem azg_vo_gelegenheit_offen :
    pausen true false [.lenken 135, .pause 15, .lenken 135, .pause 15, .lenken 100] = .offen ∧
    pausen false false [.lenken 135, .pause 15, .lenken 135, .pause 15, .lenken 100] = .nein ∧
    pausen true false [.lenken 135, .pause 30, .lenken 135, .pause 15, .lenken 100] = .ja ∧
    pausen false false [.lenken 135, .pause 30, .lenken 135, .pause 15, .lenken 100] = .nein ∧
    pausen true false [.lenken 135, .pause 22, .lenken 135, .pause 22, .lenken 100] = .offen ∧
    pausen true false [.lenken 135, .pause 22, .lenken 135, .pause 23, .lenken 100] = .ja ∧
    pausen true false [.lenken 90, .pause 15, .lenken 90, .pause 15, .lenken 90, .pause 15, .lenken 90] = .offen ∧
    pausen true false [.lenken 270, .pause 45, .lenken 135, .pause 15, .lenken 135, .pause 15, .lenken 1] = .offen ∧
    pausen true false [.lenken 271] = .nein := by
  decide

/-- Art 7: zusätzliche kurze Unterbrechungen ändern nichts. -/
theorem azg_vo_kurze_pause_schadet_nicht :
    pausen false false [.lenken 100, .pause 10, .lenken 170, .pause 45, .lenken 270] = .ja ∧
    pausen false false [.lenken 120, .pause 15, .lenken 100, .pause 14, .lenken 50, .pause 30, .lenken 270] = .ja ∧
    pausen true false [.lenken 135, .pause 30, .lenken 100, .pause 5, .lenken 35, .pause 15, .lenken 270] = .ja ∧
    pausen true false [.lenken 135, .pause 14, .lenken 135, .pause 31, .lenken 1] = .nein := by
  decide

/-- Befund (Art 8 Abs 6): Die richtige Dauer genügt nicht, wenn die Wochenruhe zu spät beginnt. -/
theorem azg_vo_wochenruhe_spaetestens :
    wochenruheRechtzeitig 8640 = true ∧ wochenruheRechtzeitig 8641 = false ∧
    zweiWochenRuhe 2700 2700 8640 false false = .ja ∧ zweiWochenRuhe 2700 2700 8641 false false = .nein ∧
    zweiWochenRuhe 2700 2700 8641 false true = .offen ∧ zweiWochenRuhe 1439 2700 8641 false true = .nein := by
  decide

/-- Art 4 und 8: tägliche und wöchentliche Ruhezeit (6. Jänner 2025 ist ein Montag). -/
theorem azg_vo_ruhezeit :
    taeglicheRuhe [660] = .regelmaessig ∧ taeglicheRuhe [659] = .reduziert ∧ taeglicheRuhe [540] = .reduziert ∧
    taeglicheRuhe [539] = .zuKurz ∧ taeglicheRuhe [180, 540] = .regelmaessig ∧ taeglicheRuhe [179, 540] = .reduziert ∧
    taeglicheRuhe [540, 180] = .reduziert ∧ reduzierteErlaubt 2 = true ∧ reduzierteErlaubt 3 = false ∧
    mehrfahrerRuhe 540 1800 = true ∧ mehrfahrerRuhe 539 1000 = false ∧ mehrfahrerRuhe 540 1801 = false ∧
    zweiWochenRuhe 2700 1440 0 false false = .ja ∧ zweiWochenRuhe 2700 1439 0 false false = .nein ∧
    zweiWochenRuhe 2699 2699 0 false false = .nein ∧ zweiWochenRuhe 2699 2699 0 true false = .offen ∧ wochenruheAusgleich ⟨2025, 1, 6⟩ ⟨2025, 2, 2⟩ 100 100 540 = true ∧
    wochenruheAusgleich ⟨2025, 1, 6⟩ ⟨2025, 2, 3⟩ 100 100 540 = false ∧
    wochenruheAusgleich ⟨2025, 1, 6⟩ ⟨2025, 2, 2⟩ 100 100 539 = false := by
  decide +kernel

/-- Art 9 Abs 1: Fähre und Bahn. -/
theorem azg_vo_faehre :
    faehreRuhe .regelmaessigTaeglich [30, 30] true false 100 = true ∧ faehreRuhe .regelmaessigTaeglich [31, 30] true true 100 = false ∧
    faehreRuhe .reduziertWoechentlich [1, 1, 1] true true 600 = false ∧ faehreRuhe .reduziertWoechentlich [] false true 600 = false ∧
    faehreRuhe .regelmaessigWoechentlich [] true true 480 = true ∧ faehreRuhe .regelmaessigWoechentlich [] true true 479 = false ∧
    faehreRuhe .regelmaessigWoechentlich [] true false 480 = false := by
  decide

/-- Art 10, 12: Entgeltverbot und Überschreitung wie im AZG. -/
theorem azg_vo_entgelt_und_abweichung :
    entgeltVerbot .voFahrzeug .strecke .ja = .ja ∧ entgeltVerbot .sonstiges .menge .nein = .nein ∧
    entgeltVerbot .oberleitungsbus .menge .ja = .offen ∧ zusatzMinuten .ja .regelmaessig true = some 120 ∧
    zusatzMinuten .ja .verkuerzt true = some 60 := by
  decide

/-- Befund (§§ 13a, 15, 15a): welche Lenkpause gilt. -/
theorem azg_welche_lenkpause :
    lenkpauseRegel .voFahrzeug true true = .unionsrecht ∧ lenkpauseRegel .sonstiges true false = .linie ∧
    lenkpauseRegel .sonstiges false true = .kollektivvertrag ∧ lenkpauseRegel .sonstiges false false = .grundfall ∧
    lenkpauseRegel .oberleitungsbus false false = .oberleitungsbus ∧ lenkpauseRegel .offen false false = .offen ∧
    Pausenregel.werte .grundfall = some (240, 30) ∧ Pausenregel.werte .linie = some (270, 45) := by
  decide

/-- Randwerte zu Art 4, 6, 7 und 8. -/
theorem azg_vo_raender :
    tagLenkzeit 600 1 = true ∧ zweiWochenLenkzeit 2040 3360 = true ∧
    pausen false true [.lenken 135, .pause 15, .lenken 135, .mitfahren 44, .lenken 1] = .offen ∧
    pausen false true [.lenken 135, .pause 15, .lenken 135, .mitfahren 29, .lenken 1] = .nein ∧
    pausen true false [.lenken 135, .pause 14, .lenken 135, .pause 14, .lenken 1] = .nein ∧
    pausen true false [.lenken 135, .pause 15, .lenken 135, .lenken 1] = .nein ∧ taeglicheRuhe [180, 539] = .zuKurz ∧
    taeglicheRuhe [] = .zuKurz ∧ zweiWochenRuhe 1440 2700 0 false false = .ja ∧ zweiWochenRuhe 1439 2700 0 false false = .nein := by
  decide

end AustrianLawLean.AZG.UnionsLenkzeiten13a
