import AustrianLawLean.Grundlagen.Datum

/-!
# Wie groß und schwer Lkw, Busse und Anhänger sein dürfen (§ 4 Abs 6 bis 9 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 4 (`NOR40279580`). Hier stehen die Abs 6 bis 9. Die Abs 1 bis 5a behandelt `KFG.Ausruestung`.

* **Größe:** höchstens 4 m hoch und 2,55 m breit, Kühlwagen 2,60 m. Ein Lkw darf 12 m lang sein, ein Lkw mit Anhänger 18,75 m, ein Sattelzug 16,5 m.
* **Gewicht:** Ein Lkw mit zwei Achsen darf 18 Tonnen haben, mit drei Achsen 25 oder 26, mit vier Achsen und zwei Lenkachsen bis 32. Ein Zug darf 40 Tonnen haben, im Vor- und Nachlauf zur Bahn oder zum Hafen 44.
* **Holz und Milch:** Bis zum nächsten geeigneten Bahnhof oder zu einem Verarbeiter, höchstens 100 km Luftlinie weit, sind mit passender Bereifung oder genug Achsen 44 Tonnen erlaubt.
* **Kipper und Ladekran:** Bis 75 km Luftlinie darf das Eigengewicht von Kippvorrichtung oder Kran dazukommen, bis zu festen Obergrenzen.
* **E-Lkw:** Das Mehrgewicht der Technik kommt dazu, bei zwei- und dreiachsigen Fahrzeugen höchstens 1 Tonne, im Zug höchstens 1 oder 2 Tonnen.
* **Die Papiere gehen vor:** Für Ihr Fahrzeug gilt das Gewicht in der Zulassung. Es kann niedriger sein als diese Grenzen.
* **Seit wann:** Die Regel für Kipper und Ladekran gilt seit 30. Juli 2026. Die übrigen Zahlen galten auch am 29. Juli 2026 schon. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §4` 101 Treffer, davon 100 abrufbar und gelesen, OGH 7, VfGH 0, alle gelesen.

* **VwGH Ra 2025/02/0181, 7. 11. 2025** (`ECLI:AT:VWGH:2025:RA2025020181.L04`): Beim Zug zählt »die Summe der tatsächlichen Gesamtgewichte«.
* **VwGH Ra 2025/02/0124, 3. 11. 2025** (`ECLI:AT:VWGH:2025:RA2025020124.L01`): Das höchste zulässige Gesamtgewicht ist für jedes Fahrzeug einzeln festgesetzt.
* **VwGH Ro 2022/02/0024, 23. 11. 2022** (`ECLI:AT:VWGH:2022:RO2022020024.J05`): Ist die Summe der erlaubten Achslasten höher als das erlaubte Gesamtgewicht, kann beides getrennt bestraft werden.
* **VwGH Ra 2025/02/0175, 16. 10. 2025** (`ECLI:AT:VWGH:2025:RA2025020175.L04`): Wer Holz fährt, muss sich die Kenntnisse verschaffen, um eine Überladung zuverlässig zu erkennen.

## Zweifel

* **Vier Achsen ohne zwei Lenkachsen:** Ob 32 Tonnen auch dann erlaubt sind, wenn jede Antriebsachse Doppelbereifung hat und höchstens 9.500 kg trägt, sagt der Satzbau des § 4 Abs 7 Z 4 nicht klar. Die Richtlinie 96/53/EG (Anhang I Nr 2.3.3) verlangt auch dann zwei Lenkachsen. Das Modell gibt keinen Wert an. Rechnen Sie zur Sicherheit mit 26 Tonnen.
* **Weiter zum Terminal mit einem Container von 45 Fuß:** Wird die Entfernung für den Vor- und Nachlauf überschritten, darf der Zug nach § 4 Abs 6 höchstens 40 Tonnen haben. Der Zuschlag für E-Lkw erhöht nur die Summen „in diesem Absatz“, also die des Abs 7a. Das Modell rechnet ihn hier deshalb nicht dazu.
* **1 t oder 2 t beim Zug:** Das Gesetz sagt „höchstens jedoch um 1 t bzw. 2 t“. Das Modell liest: 1 t bei alternativem Antrieb, 2 t bei emissionsfreien Fahrzeugen.
* **Kipper:** Ist ein Fahrzeug schon nach den allgemeinen Regeln schwerer als die Obergrenze für Kipper, bleibt es nach dem Modell bei der allgemeinen Grenze.
* **Sattelanhänger und Starrdeichselanhänger** nimmt das Gesetz von den Grenzen für Anhänger aus und nennt keine eigene Zahl. Das Modell gibt dann keinen Wert an.

## Nicht modelliert

* @nicht-modelliert 10011384/p4/abs6a/z1/satz1: Zweck der Ausnahme für Luftleiteinrichtungen.
* @nicht-modelliert 10011384/p4/abs6a/z1/satz3: Luftleiteinrichtungen müssen auch im kombinierten Verkehr verwendbar und sicher sein.
* @nicht-modelliert 10011384/p4/abs6a/z1/satz4: Befestigung und Sichtbarkeit der Leuchten hinter Luftleiteinrichtungen.
* @nicht-modelliert 10011384/p4/abs6a/z2: Längeres Führerhaus, wenn die Genehmigung Aerodynamik und Sicherheit bestätigt.
* @nicht-modelliert 10011384/p4/abs7/s1: Achsen bis 1 m Abstand zählen als eine. Eingabe ist die Zahl der so gezählten Achsen.
* @nicht-modelliert 10011384/p4/abs7d/satz2: Das Eigengewicht von Kippvorrichtung oder Kran steht im Genehmigungsdokument.
* @nicht-modelliert 10011384/p4/abs9/satz1: Einleitung der weiteren Merkmale.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 4 Abs 6 bis 9 KFG: Höchstmaße und Höchstgewichte von Lkw, Bus, Anhänger und Zug (18 bis 44 Tonnen), Holz und Milch, Kipper und Ladekran, E-Lkw, Achslasten | `lkw_gewicht`, `zug_gewicht`, `kipper_zuschlag`, `lkw_masse`, `achslasten`

namespace AustrianLawLean.KFG.MasseUndGewichte

open Grundlagen (Datum)

/-! ### Maße (Abs 6, 6a, 7a) in Millimetern -/

/-- Fahrzeug oder Zug für die Höchstlänge. -/
inductive Laenge where
  /-- Kraftfahrzeug oder Anhänger, ausgenommen Sattelanhänger, Omnibus, Gelenkkraftfahrzeug. -/
  | einzeln
  | gelenkkraftfahrzeug
  | gelenkbus
  | busZweiAchsen
  | busMehrAchsen
  /-- Kraftwagen mit Anhänger. -/
  | zug
  | sattelkraftfahrzeug
  deriving DecidableEq, Repr

/-- § 4 Abs 6 Z 3 und Abs 7a: Höchstlänge in mm. Mit einem Container oder Wechselaufbau von 45 Fuß im kombinierten Verkehr 150 mm mehr.
    * @key 10011384/p4/abs6/z3/satz1
    * @key 10011384/p4/abs6/z3/satz2
    * @key 10011384/p4/abs6/s1
    * @key 10011384/p4/abs7a/satz2 -/
def hoechstlaenge (l : Laenge) (container45imKombiverkehr : Bool) : Nat :=
  (match l with
    | .einzeln => 12000
    | .gelenkkraftfahrzeug => 18000
    | .gelenkbus => 18750
    | .busZweiAchsen => 13500
    | .busMehrAchsen => 15000
    | .zug => 18750
    | .sattelkraftfahrzeug => 16500) + (if container45imKombiverkehr then 150 else 0)

/-- § 4 Abs 6 Z 1 und 2: Bleiben Höhe und Breite (mm) in den Grenzen? 4 m hoch; 2,55 m breit, klimatisierte Fahrzeuge 2,60 m.
    * @key 10011384/p4/abs6/satz1
    * @key 10011384/p4/abs6/z2 -/
def hoeheBreiteErlaubt (klimatisiert : Bool) (hoehe breite : Nat) : Bool := decide (hoehe ≤ 4000) && decide (breite ≤ (if klimatisiert then 2600 else 2550))

/-- § 4 Abs 6a: Darf die Luftleiteinrichtung am Heck so weit hinausragen? Ausgeklappt höchstens 500 mm über die Höchstlänge, eingeklappt höchstens 200 mm. Länger laden darf man deshalb nicht.
    * @key 10011384/p4/abs6a/satz1
    * @key 10011384/p4/abs6a/z1/satz2
    * @key 10011384/p4/abs6a/s1 -/
def luftleiteinrichtungErlaubt (ausgeklappt eingeklappt : Nat) (laengereLadung : Bool) : Bool := decide (ausgeklappt ≤ 500) && decide (eingeklappt ≤ 200) && !laengereLadung

/-- § 4 Abs 9 lit e: Bleibt der Bus samt Schibox in der Höchstlänge?
    * @key 10011384/p4/abs9/lite -/
def busMitSchibox (l : Laenge) (bus box : Nat) : Bool := decide (bus + box ≤ hoechstlaenge l false)

/-! ### Gewicht des einzelnen Fahrzeugs (Abs 7) in kg -/

/-- Bereifung und Federung der angetriebenen Achsen. -/
inductive Antriebsachse where
  | einfach
  /-- Doppelbereifung und Luftfederung (oder gleichwertige Federung). -/
  | doppeltMitLuft
  /-- Jede Antriebsachse mit Doppelbereifung und höchstens 9.500 kg je Achse. -/
  | doppeltBis9500
  deriving DecidableEq, Repr

/-- Fahrzeug für das Höchstgewicht. Achsen mit höchstens 1 m Abstand zählen als eine. -/
inductive Fahrzeug where
  /-- Lkw und andere Kraftfahrzeuge. `mehrgewicht`: zusätzliches Gewicht der alternativen Antriebstechnik in kg, sonst 0. -/
  | kraftfahrzeug (achsen : Nat) (a : Antriebsachse) (zweiLenkachsen betonmischer : Bool) (mehrgewicht : Nat)
  | omnibus (achsen : Nat) (a : Antriebsachse) (zweiLenkachsen : Bool) (mehrgewicht : Nat)
  | gelenkkraftfahrzeug
  | gelenkbusDreiAchsen (mehrgewicht : Nat)
  | einachsanhaenger
  /-- Anhänger mit mehreren Achsen. `landwirtschaft40`: landwirtschaftlich und höchstens 40 km/h. -/
  | anhaenger (achsen : Nat) (landwirtschaft40 : Bool)
  /-- Sattelanhänger oder Starrdeichselanhänger. -/
  | sattelOderStarrdeichsel
  deriving DecidableEq, Repr

/-- Mehrgewicht der alternativen Technik, höchstens `h` kg. -/
def zuschlag (mehr h : Nat) : Nat := min mehr h

/-- § 4 Abs 7 Z 2 bis 4a: Höchstgewicht mit mehr als zwei Achsen. `none`: vier Achsen, `doppeltBis9500`, aber keine zwei Lenkachsen; das ist nicht geklärt (siehe Zweifel).
    * @key 10011384/p4/abs7/z3/satz1
    * @key 10011384/p4/abs7/z3/lita
    * @key 10011384/p4/abs7/z3a
    * @key 10011384/p4/abs7/z4/satz1
    * @key 10011384/p4/abs7/z4/lita
    * @key 10011384/p4/abs7/z4a/satz1
    * @key 10011384/p4/abs7/z4a/lita -/
def mehrachsig (achsen : Nat) (a : Antriebsachse) (zweiLenkachsen betonmischer : Bool) (mehrgewicht : Nat) : Option Nat :=
  if 3 < achsen && a != .einfach && zweiLenkachsen then some (if betonmischer then 36000 else 32000)
  else if 3 < achsen && a == .doppeltBis9500 then none
  else some ((if a == .einfach then 25000 else 26000) + (if achsen == 3 then zuschlag mehrgewicht 1000 else 0))

/-- § 4 Abs 7: Höchstes erlaubtes Gesamtgewicht in kg. `none`: Das Gesetz nennt hier keine Zahl, die Zahl ist nicht geklärt, oder die Eingabe passt nicht (weniger als zwei Achsen; dafür gibt es `einachsanhaenger`).
    * @key 10011384/p4/abs7/satz1
    * @key 10011384/p4/abs7/z1b
    * @key 10011384/p4/abs7/z5/s1
    * @key 10011384/p4/abs7/z5a -/
def hoechstgewicht : Fahrzeug → Option Nat
  | .kraftfahrzeug n a l b m => if n < 2 then none else if n = 2 then some (18000 + zuschlag m 1000) else mehrachsig n a l b m
  | .omnibus n a l m => if n < 2 then none else if n = 2 then some 19500 else mehrachsig n a l false m
  | .gelenkkraftfahrzeug => some 38000
  | .gelenkbusDreiAchsen m => some (28000 + zuschlag m 1000)
  | .einachsanhaenger => some 10000
  | .anhaenger n l => if n < 2 then none else some (if n = 2 then 18000 else if 3 < n && l then 32000 else 24000)
  | .sattelOderStarrdeichsel => none

/-- § 4 Abs 7c: Mehrgewicht der Batterie für elektrische Hilfsaggregate, höchstens 1.000 kg.
    * @key 10011384/p4/abs7c -/
def mitHilfsaggregat (grenze batterieKg : Nat) : Nat := grenze + zuschlag batterieKg 1000

/-! ### Gewicht des Zugs (Abs 7a) -/

/-- Art der Fahrt mit Anhänger. -/
inductive Zugfahrt where
  | gewoehnlich
  /-- Vor- oder Nachlauf. `weiterAls`: Die Entfernung in § 2 Z 40 wird mit einem 45-Fuß-Container überschritten, um das nächste geeignete Terminal zu erreichen. -/
  | vorNachlauf (weiterAls : Bool)
  /-- Holz aus dem Wald oder Rohmilch. `zielPasst`: Die Fahrt geht zum nächstgelegenen technisch geeigneten Verladebahnhof oder zu einem Verarbeitungsbetrieb. -/
  | holzOderMilch (zielPasst : Bool) (luftlinieKm : Nat) (anhaengerHintenDoppelt beideMehrAlsZweiAchsen : Bool)
  /-- Sattelzug mit kranbarem Sattelanhänger. -/
  | kranbarerSattel (nurInOesterreich : Bool)
  deriving DecidableEq, Repr

/-- Antrieb des Zugs. -/
inductive Technik where
  | herkoemmlich
  /-- Alternativer Antrieb: zusätzliches Gewicht in kg. -/
  | alternativ (mehr : Nat)
  /-- Emissionsfrei: zusätzliches Gewicht in kg. -/
  | emissionsfrei (mehr : Nat)
  deriving DecidableEq, Repr

/-- § 4 Abs 7a und Abs 6 letzter Satz: Höchste Summe der Gesamtgewichte in kg. Bei `vorNachlauf true` bleibt es auch mit anderem Antrieb bei 40.000 kg (siehe Zweifel).
    * @key 10011384/p4/abs7a/satz1
    * @key 10011384/p4/abs7a/satz3
    * @key 10011384/p4/abs7a/satz5 -/
def zuggewicht (z : Zugfahrt) (t : Technik) : Nat :=
  let mehr := match t with | .herkoemmlich => 0 | .alternativ m => zuschlag m 1000 | .emissionsfrei m => zuschlag m 2000
  match z with
  | .gewoehnlich => 40000 + mehr
  | .vorNachlauf w => if w then 40000 else 44000 + mehr
  | .holzOderMilch ziel km d b => (if ziel && km ≤ 100 && (d || b) then 44000 else 40000) + mehr
  | .kranbarerSattel i => (if i then 41000 else 40000) + mehr

/-- § 4 Abs 7a Satz 4: Darf der Zug wegen des Gewichts fahren? Ein Mobilkran darf jedenfalls einen Anhänger für einen Pkw ziehen.
    * @key 10011384/p4/abs7a/satz4 -/
def zugErlaubt (mobilkranMitPkwAnhaenger : Bool) (z : Zugfahrt) (t : Technik) (summe : Nat) : Bool := mobilkranMitPkwAnhaenger || decide (summe ≤ zuggewicht z t)

/-! ### Tankwagen, Kipper, Ladekran (Abs 7b, 7d) -/

/-- Gruppen für die besonderen Obergrenzen. -/
inductive Gruppe where
  | zweiAchsen
  | dreiAchsen
  | mehrAchsen
  | mitAnhaenger
  | sattel
  deriving DecidableEq, Repr

/-- § 4 Abs 7b: Höchstgewicht eines Saug-Druck-Tankfahrzeugs in kg.
    * @key 10011384/p4/abs7b -/
def saugDruckTank : Gruppe → Nat
  | .zweiAchsen => 20000
  | .dreiAchsen => 29000
  | .mehrAchsen => 37000
  | .mitAnhaenger => 44000
  | .sattel => 42000

/-- § 4 Abs 7d: Obergrenze für Kipper und Fahrzeuge mit Ladekran in kg. -/
def kipperObergrenze : Gruppe → Nat
  | .zweiAchsen => 20000
  | .dreiAchsen => 29000
  | .mehrAchsen => 37000
  | .mitAnhaenger => 42000
  | .sattel => 42000

/-- Seit diesem Tag gilt § 4 Abs 7d. -/
def kipperRegelSeit : Datum := ⟨2026, 7, 30⟩

/-- § 4 Abs 7d Satz 1: Höchstgewicht mit Kippvorrichtung oder Ladekran. `am`: Tag der Fahrt, vor dem 30. Juli 2026 gab es keinen Zuschlag. `grenze`: allgemeine Grenze; `vorrichtungKg`: Eigengewicht der Vorrichtung. Nur für Baumaterial, Arbeitsgerät und Baumaschinen bis 75 km Luftlinie.
    * @key 10011384/p4/abs7d/satz1 -/
def kipperGewicht (am : Datum) (g : Gruppe) (grenze vorrichtungKg luftlinieKm : Nat) (bautransport : Bool) : Nat :=
  if kipperRegelSeit.le am && bautransport && luftlinieKm ≤ 75 then max grenze (min (grenze + vorrichtungKg) (kipperObergrenze g)) else grenze

/-! ### Achslasten und weitere Merkmale (Abs 8 und 9) -/

/-- § 4 Abs 8 Satz 1: Höchste Achslast in kg. Eine gelenkte Achse zählt bei mehreren Antriebsachsen nicht als Antriebsachse.
    * @key 10011384/p4/abs8/satz1 -/
def achslast (angetrieben gelenkt mehrereAntriebsachsen : Bool) : Nat := if angetrieben && !(gelenkt && mehrereAntriebsachsen) then 11500 else 10000

/-- § 4 Abs 8: Höchste Summe der Achslasten einer Doppelachse in kg nach dem Achsabstand in mm. Für Kraftfahrzeuge ab 1,8 m nennt das Gesetz keine Zahl.
    * @key 10011384/p4/abs8/satz2
    * @key 10011384/p4/abs8/satz3
    * @key 10011384/p4/abs8/satz4
    * @key 10011384/p4/abs8/satz5
    * @key 10011384/p4/abs8/satz6 -/
def doppelachse (anhaenger : Bool) (a : Antriebsachse) (abstand : Nat) : Option Nat :=
  if abstand < 1000 then some (if anhaenger then 11000 else 11500)
  else if abstand < 1300 then some 16000
  else if abstand < 1800 then some (if !anhaenger && a != .einfach then 19000 else 18000)
  else if anhaenger then some 20000 else none

/-- § 4 Abs 8 letzter Satz: Höchste Summe der Achslasten einer Dreifachachse von Anhängern in kg. Über 1,4 m nennt das Gesetz keine Zahl.
    * @key 10011384/p4/abs8/satz7 -/
def dreifachachse (abstand : Nat) : Option Nat := if abstand ≤ 1300 then some 21000 else if abstand ≤ 1400 then some 24000 else none

/-- § 4 Abs 9 lit a: Liegt genug Gewicht auf den Antriebsachsen? Mindestens 25 Prozent des Gesamtgewichts.
    * @key 10011384/p4/abs9/lita -/
def antriebGenugBelastet (antriebKg gesamtKg : Nat) : Bool := decide (gesamtKg ≤ 4 * antriebKg)

/-- § 4 Abs 9 lit b: Ist der Abstand zwischen Lkw und Anhänger groß genug? 3 m zwischen letzter und erster Achse, wenn beide mehr als 3.500 kg wiegen dürfen.
    * @key 10011384/p4/abs9/litb -/
def abstandZumAnhaenger (lkwKg anhaengerKg abstandMm : Nat) : Bool := !(decide (3500 < lkwKg) && decide (3500 < anhaengerKg)) || decide (3000 ≤ abstandMm)

/-- § 4 Abs 9 lit c: Passt das Gewicht eines Vierachsers zum Achsabstand? In Tonnen höchstens das Fünffache des Abstands in Metern, also in kg höchstens das Fünffache in mm. Mit zwei Doppelachsen ab 4 m Abstand gilt die Regel nicht.
    * @key 10011384/p4/abs9/litc/satz1
    * @key 10011384/p4/abs9/litc/satz2 -/
def vierachserPasst (kg abstandMm : Nat) (doppelachsenAbstand : Option Nat) : Bool := doppelachsenAbstand.any (fun d => decide (4000 ≤ d)) || decide (kg ≤ 5 * abstandMm)

/-- § 4 Abs 9 lit d: Liegt der Sattelzapfen richtig? Höchstens 2,04 m bis zum Kopf des Sattelanhängers.
    * @key 10011384/p4/abs9/litd -/
def sattelzapfenRichtig (abstandMm : Nat) : Bool := decide (abstandMm ≤ 2040)

/-! ### Sätze -/

/-- **Maße:** Lkw 12 m, Zug 18,75 m, Sattelzug 16,5 m; 4 m hoch, 2,55 m breit, Kühlwagen 2,60 m. -/
theorem lkw_masse :
    hoechstlaenge .einzeln false = 12000 ∧ hoechstlaenge .gelenkkraftfahrzeug false = 18000 ∧ hoechstlaenge .gelenkbus false = 18750 ∧ hoechstlaenge .busZweiAchsen false = 13500 ∧ hoechstlaenge .busMehrAchsen false = 15000 ∧ hoechstlaenge .zug false = 18750 ∧ hoechstlaenge .sattelkraftfahrzeug false = 16500 ∧ hoechstlaenge .sattelkraftfahrzeug true = 16650 ∧
    hoeheBreiteErlaubt false 4000 2550 = true ∧ hoeheBreiteErlaubt false 4001 2550 = false ∧ hoeheBreiteErlaubt false 4000 2551 = false ∧ hoeheBreiteErlaubt true 4000 2600 = true ∧ hoeheBreiteErlaubt true 4000 2601 = false ∧
    luftleiteinrichtungErlaubt 500 200 false = true ∧ luftleiteinrichtungErlaubt 501 200 false = false ∧ luftleiteinrichtungErlaubt 500 201 false = false ∧ luftleiteinrichtungErlaubt 500 200 true = false ∧ busMitSchibox .busZweiAchsen 12500 1000 = true ∧ busMitSchibox .busZweiAchsen 12500 1001 = false := by decide

/-- **Einzelnes Fahrzeug:** 18 Tonnen mit zwei Achsen, 25 oder 26 mit drei, 32 mit vier Achsen und zwei Lenkachsen, Betonmischer 36. -/
theorem lkw_gewicht :
    hoechstgewicht (.kraftfahrzeug 2 .einfach false false 0) = some 18000 ∧ hoechstgewicht (.kraftfahrzeug 2 .einfach false false 700) = some 18700 ∧ hoechstgewicht (.kraftfahrzeug 2 .einfach false false 1500) = some 19000 ∧
    hoechstgewicht (.kraftfahrzeug 3 .einfach false false 0) = some 25000 ∧ hoechstgewicht (.kraftfahrzeug 3 .doppeltMitLuft false false 0) = some 26000 ∧ hoechstgewicht (.kraftfahrzeug 3 .doppeltBis9500 false false 1500) = some 27000 ∧
    hoechstgewicht (.kraftfahrzeug 4 .doppeltMitLuft true false 0) = some 32000 ∧ hoechstgewicht (.kraftfahrzeug 4 .doppeltMitLuft false false 0) = some 26000 ∧ hoechstgewicht (.kraftfahrzeug 4 .doppeltBis9500 true false 0) = some 32000 ∧ hoechstgewicht (.kraftfahrzeug 4 .doppeltBis9500 false false 0) = none ∧ hoechstgewicht (.kraftfahrzeug 4 .doppeltBis9500 false true 0) = none ∧ hoechstgewicht (.kraftfahrzeug 1 .einfach false false 0) = none ∧ hoechstgewicht (.kraftfahrzeug 3 .doppeltMitLuft true false 0) = some 26000 ∧ hoechstgewicht (.kraftfahrzeug 4 .einfach true false 900) = some 25000 ∧ hoechstgewicht (.kraftfahrzeug 4 .doppeltMitLuft true true 0) = some 36000 := by decide

/-- **Bus und Anhänger:** Bus mit zwei Achsen 19,5 Tonnen, Gelenkbus 28, Einachsanhänger 10, größere Anhänger 18 oder 24. -/
theorem bus_und_anhaenger_gewicht :
    hoechstgewicht (.omnibus 2 .einfach false 500) = some 19500 ∧ hoechstgewicht (.omnibus 3 .doppeltMitLuft false 0) = some 26000 ∧ hoechstgewicht (.omnibus 4 .doppeltBis9500 true 0) = some 32000 ∧ hoechstgewicht (.omnibus 4 .doppeltBis9500 false 0) = none ∧ hoechstgewicht (.omnibus 1 .einfach false 0) = none ∧ hoechstgewicht (.anhaenger 1 false) = none ∧ hoechstgewicht .gelenkkraftfahrzeug = some 38000 ∧ hoechstgewicht (.gelenkbusDreiAchsen 0) = some 28000 ∧ hoechstgewicht (.gelenkbusDreiAchsen 1200) = some 29000 ∧
    hoechstgewicht .einachsanhaenger = some 10000 ∧ hoechstgewicht (.anhaenger 2 false) = some 18000 ∧ hoechstgewicht (.anhaenger 3 false) = some 24000 ∧ hoechstgewicht (.anhaenger 3 true) = some 24000 ∧ hoechstgewicht (.anhaenger 4 true) = some 32000 ∧ hoechstgewicht (.anhaenger 4 false) = some 24000 ∧ hoechstgewicht .sattelOderStarrdeichsel = none ∧
    mitHilfsaggregat 18000 400 = 18400 ∧ mitHilfsaggregat 18000 1400 = 19000 := by decide

/-- **Zug:** 40 Tonnen, zur Bahn und zum Hafen 44. Holz und Milch 44 Tonnen nur zum passenden Ziel, bis 100 km und mit passender Bereifung oder Achsenzahl. -/
theorem zug_gewicht :
    zuggewicht .gewoehnlich .herkoemmlich = 40000 ∧ zuggewicht (.vorNachlauf false) .herkoemmlich = 44000 ∧ zuggewicht (.vorNachlauf true) .herkoemmlich = 40000 ∧ zuggewicht (.vorNachlauf true) (.alternativ 500) = 40000 ∧ zuggewicht (.vorNachlauf false) (.alternativ 500) = 44500 ∧
    zuggewicht (.holzOderMilch true 100 true false) .herkoemmlich = 44000 ∧ zuggewicht (.holzOderMilch true 100 false true) .herkoemmlich = 44000 ∧ zuggewicht (.holzOderMilch true 101 true true) .herkoemmlich = 40000 ∧ zuggewicht (.holzOderMilch true 50 false false) .herkoemmlich = 40000 ∧ zuggewicht (.holzOderMilch false 50 true true) .herkoemmlich = 40000 ∧ zuggewicht (.holzOderMilch true 50 true true) (.emissionsfrei 2500) = 46000 ∧
    zuggewicht (.kranbarerSattel true) .herkoemmlich = 41000 ∧ zuggewicht (.kranbarerSattel false) .herkoemmlich = 40000 ∧ zuggewicht (.kranbarerSattel true) (.alternativ 300) = 41300 ∧ zuggewicht .gewoehnlich (.alternativ 1500) = 41000 ∧ zuggewicht .gewoehnlich (.emissionsfrei 1500) = 41500 ∧ zuggewicht .gewoehnlich (.emissionsfrei 2500) = 42000 ∧
    zugErlaubt false .gewoehnlich .herkoemmlich 40000 = true ∧ zugErlaubt false .gewoehnlich .herkoemmlich 40001 = false ∧ zugErlaubt true .gewoehnlich .herkoemmlich 60000 = true := by decide

/-- **Kipper und Ladekran:** Ein Dreiachser mit 26 Tonnen und einem Kran von 2,5 Tonnen darf 28,5 Tonnen haben, mit 4 Tonnen Kran nur 29. Ab 76 km, ohne Bautransport oder vor dem 30. Juli 2026 bleibt es bei 26. -/
theorem kipper_zuschlag :
    kipperGewicht ⟨2026, 12, 28⟩ .dreiAchsen 26000 2500 75 true = 28500 ∧ kipperGewicht ⟨2026, 12, 28⟩ .dreiAchsen 26000 4000 75 true = 29000 ∧ kipperGewicht ⟨2026, 12, 28⟩ .dreiAchsen 26000 2500 76 true = 26000 ∧ kipperGewicht ⟨2026, 12, 28⟩ .dreiAchsen 26000 2500 10 false = 26000 ∧ kipperGewicht ⟨2026, 7, 29⟩ .dreiAchsen 26000 2500 75 true = 26000 ∧ kipperGewicht ⟨2026, 7, 30⟩ .dreiAchsen 26000 2500 75 true = 28500 ∧
    kipperGewicht ⟨2026, 12, 28⟩ .zweiAchsen 18000 3000 10 true = 20000 ∧ kipperGewicht ⟨2026, 12, 28⟩ .mehrAchsen 32000 6000 10 true = 37000 ∧ kipperGewicht ⟨2026, 12, 28⟩ .mitAnhaenger 40000 3000 10 true = 42000 ∧ kipperGewicht ⟨2026, 12, 28⟩ .sattel 40000 3000 10 true = 42000 ∧ kipperGewicht ⟨2026, 12, 28⟩ .mitAnhaenger 44000 3000 10 true = 44000 ∧
    [Gruppe.zweiAchsen, .dreiAchsen, .mehrAchsen, .mitAnhaenger, .sattel].map saugDruckTank = [20000, 29000, 37000, 44000, 42000] := by decide

/-- **Achslasten:** 10 Tonnen, angetrieben 11,5. Bei der Doppelachse zählt der Abstand. -/
theorem achslasten :
    achslast false false false = 10000 ∧ achslast true false false = 11500 ∧ achslast true true true = 10000 ∧ achslast true true false = 11500 ∧
    doppelachse false .einfach 999 = some 11500 ∧ doppelachse false .einfach 1000 = some 16000 ∧ doppelachse false .einfach 1299 = some 16000 ∧ doppelachse false .einfach 1300 = some 18000 ∧ doppelachse false .doppeltMitLuft 1799 = some 19000 ∧ doppelachse false .einfach 1800 = none ∧
    doppelachse true .einfach 999 = some 11000 ∧ doppelachse true .doppeltMitLuft 1300 = some 18000 ∧ doppelachse true .einfach 1800 = some 20000 ∧ dreifachachse 1300 = some 21000 ∧ dreifachachse 1301 = some 24000 ∧ dreifachachse 1400 = some 24000 ∧ dreifachachse 1401 = none := by decide

/-- **Weitere Merkmale:** ein Viertel des Gewichts auf den Antriebsachsen, 3 m Abstand zum Anhänger, Achsabstand beim Vierachser, Sattelzapfen bis 2,04 m. -/
theorem lkw_merkmale :
    antriebGenugBelastet 10000 40000 = true ∧ antriebGenugBelastet 9999 40000 = false ∧ abstandZumAnhaenger 18000 18000 3000 = true ∧ abstandZumAnhaenger 18000 18000 2999 = false ∧ abstandZumAnhaenger 3500 18000 2000 = true ∧ abstandZumAnhaenger 18000 3500 2000 = true ∧ abstandZumAnhaenger 3501 3501 2999 = false ∧
    vierachserPasst 32000 6400 none = true ∧ vierachserPasst 32000 6399 none = false ∧ vierachserPasst 32000 6000 (some 4000) = true ∧ vierachserPasst 32000 6000 (some 3999) = false ∧ sattelzapfenRichtig 2040 = true ∧ sattelzapfenRichtig 2041 = false := by decide

end AustrianLawLean.KFG.MasseUndGewichte
