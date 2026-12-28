import AustrianLawLean.KFG.Fahrzeugarten

/-!
# Welche Leuchten Auto und Anhänger haben müssen (§§ 14 bis 19 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 14 (`NOR40166254`), § 15 (`NOR40180847`), § 16 (`NOR40148521`), § 17 (`NOR40030461`), § 18 (`NOR40147603`), § 19 (`NOR40147604`). Wann das Licht einzuschalten ist, steht in `KFG.Beleuchtung`.

* **Alte Fahrzeuge:** Alles hier gilt für neuere Fahrzeuge. Für ältere gibt es Ausnahmen (§ 132 KFG), etwa bei der dritten Bremsleuchte, der Nebelschlussleuchte, der Konturmarkierung und dem Rückfahrscheinwerfer am Anhänger.
* **Bremslichter:** Ein Pkw braucht drei, andere mehrspurige Fahrzeuge zwei.
* **Nebelschlussleuchte:** eine oder zwei. Eine einzelne sitzt links oder in der Mitte.
* **Rückfahrscheinwerfer:** einer oder zwei. Anhänger über 750 kg brauchen ihn auch, über 6 m Länge zwei.
* **Anhänger:** hinten rote dreieckige Rückstrahler mit der Spitze nach oben, immer in gerader Zahl, vorne zwei weiße. Für kleine Anhänger hinter dem Motorrad gilt eine Erleichterung. Autos dürfen hinten keine dreieckigen haben.
* **Breite Fahrzeuge:** Pkw, Busse, Lkw und Anhänger über 2,10 m Breite brauchen Umrissleuchten, über 6 m Länge Seitenmarkierungsleuchten.
* **Warnblinkanlage:** Jedes mehrspurige Kraftfahrzeug mit Blinkern braucht sie.
* **Motorräder und Mopeds:** Für sie gelten die Vorschriften der EU.
* **Seit wann:** § 14 gilt seit 17. Dezember 2014, § 15 seit 9. Juni 2016, § 16 seit 1. März 2013, § 17 seit 25. Mai 2002, §§ 18 und 19 seit 26. Februar 2013. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §14` 15 Treffer, `§15` 4, `§16` 1, `§17` 1, `§18` 2, `§19` 3, OGH 1, 0, 1, 1, 0 und 0, VfGH 0, alle gelesen.

* **VwGH Ra 2024/02/0223, 7. 5. 2026** (`ECLI:AT:VWGH:2026:RA2024020223.L03`): Für den Anbau der Leuchten verweist das EU-Recht auf die UN-Regelung Nr. 48.
* **OGH RS0065642, 29. 2. 1984** (`ECLI:AT:OGH0002:1984:RS0065642`): Der OGH sagte 1984 zu den Rückstrahlern nach § 16 Abs 2, dass sie für im Ausland zugelassene Anhänger nicht gelten.

## Zweifel

* **Kleine Anhänger ohne Bremslicht oder Blinker:** Maßgeblich ist, ob die Leuchten des Zugfahrzeugs für die Nachfolgenden sichtbar bleiben. Eine Größe nennt das Gesetz nicht. Eingabe des Modells.
* **Alte Fahrzeuge:** Ob eine Ausnahme des § 132 gilt, ist eine Eingabe. Gilt eine, bleibt das Ergebnis `offen`, denn frühere Fassungen rechnet das Modell nicht.
* **Kleiner Anhänger hinter dem Motorrad:** Nach § 16 Abs 1 müssen solche Anhänger „mit nur einer der sonst für Anhänger vorgeschriebenen Leuchten ausgerüstet sein“. Das Modell liest das als Erleichterung, zwei Leuchten sind also auch richtig. Ob auch ein einzelner Rückstrahler genügt, sagt der Satz nicht klar. Bei nur einem bleibt das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10011384/p14/abs1/satz2: Abblendlicht nur mit einem Scheinwerferpaar.
* @nicht-modelliert 10011384/p14/abs1/satz3: Getrennte Scheinwerfer für Fern- und Abblendlicht sind erlaubt.
* @nicht-modelliert 10011384/p14/abs1/satz5: Symmetrischer Anbau.
* @nicht-modelliert 10011384/p14/abs1/satz6: Wie weit das Licht reichen muss.
* @nicht-modelliert 10011384/p14/abs1/satz7: Kontrollleuchte für das Fernlicht.
* @nicht-modelliert 10011384/p14/abs1/satz8: Gleichzeitiges Abblenden.
* @nicht-modelliert 10011384/p14/abs1/satz9: Anbau nach der EU-Richtlinie.
* @nicht-modelliert 10011384/p14/abs1/satz10: Leuchtweitenregulierung.
* @nicht-modelliert 10011384/p14/abs1/satz11: Kurvenlicht ist erlaubt.
* @nicht-modelliert 10011384/p14/abs3: Farbe, Anbau und Schaltung der Begrenzungsleuchten; dass zwei nötig sind, steht in `vornePflicht`.
* @nicht-modelliert 10011384/p14/abs4/satz2: Symmetrischer Anbau.
* @nicht-modelliert 10011384/p14/abs4/satz3: Schlusslicht brennt mit den Scheinwerfern.
* @nicht-modelliert 10011384/p14/abs4a/satz2: Farbe der Nebelschlussleuchte.
* @nicht-modelliert 10011384/p14/abs4a/satz5: Kontrollleuchte.
* @nicht-modelliert 10011384/p14/abs5/satz3: Symmetrischer Anbau.
* @nicht-modelliert 10011384/p14/abs5/satz5: Farbe des hintersten seitlichen Rückstrahlers.
* @nicht-modelliert 10011384/p14/abs6b/satz2: Farbe der hintersten Seitenmarkierungsleuchte.
* @nicht-modelliert 10011384/p14/abs6c/satz2: Einleitung der Konturmarkierungen.
* @nicht-modelliert 10011384/p14/abs6c/s1/satz1: Ende dieser Aufzählung.
* @nicht-modelliert 10011384/p14/abs6c/s1/satz3: Linienmarkierung, wenn die Form nichts anderes zulässt.
* @nicht-modelliert 10011384/p14/abs6c/s1/satz5: Die Linie darf unterbrochen sein.
* @nicht-modelliert 10011384/p14/abs7: Weitere Leuchten an überbreiten Fahrzeugen.
* @nicht-modelliert 10011384/p14/abs8: Gleich starkes und gleichfarbiges Licht, Parklichtschaltung.
* @nicht-modelliert 10011384/p14/abs9: Feste Verbindung mit dem Fahrzeug und Leuchtenträger.
* @nicht-modelliert 10011384/p15/t1: Für Motorräder, Mopeds und andere Fahrzeuge der Klasse L verweist das Gesetz auf EU-Recht.
* @nicht-modelliert 10011384/p16/abs1/satz5: Rückstrahler am Leuchtenträger.
* @nicht-modelliert 10011384/p16/abs2/satz4: Scheinwerfer an selbst gelenkten Anhängern.
* @nicht-modelliert 10011384/p16/abs2/satz5: Verweis auf § 14.
* @nicht-modelliert 10011384/p16/abs3/satz2: Farbe der hintersten Seitenmarkierungsleuchte.
* @nicht-modelliert 10011384/p16/abs3/satz4: Farbe des hintersten seitlichen Rückstrahlers.
* @nicht-modelliert 10011384/p16/abs6/satz2: Einleitung der Konturmarkierungen.
* @nicht-modelliert 10011384/p16/abs6/s1/satz1: Ende dieser Aufzählung.
* @nicht-modelliert 10011384/p16/abs6/s1/satz3: Linienmarkierung, wenn die Form nichts anderes zulässt.
* @nicht-modelliert 10011384/p16/abs6/s1/satz5: Die Linie darf unterbrochen sein.
* @nicht-modelliert 10011384/p17: Leuchten an Streu- und Schneeräumfahrzeugen.
* @nicht-modelliert 10011384/p18/abs1/satz3: Was eine Bremsleuchte ist.
* @nicht-modelliert 10011384/p18/abs1/satz4: Bremslicht ist heller als Schlusslicht.
* @nicht-modelliert 10011384/p18/abs2/satz1: Einleitung der Ausnahmen.
* @nicht-modelliert 10011384/p18/abs2/z1: Hinweis des RIS auf eine aufgehobene Ziffer.
* @nicht-modelliert 10011384/p18/abs3: Symmetrischer Anbau.
* @nicht-modelliert 10011384/p18/abs4: Hinweis des RIS auf einen aufgehobenen Absatz.
* @nicht-modelliert 10011384/p18/abs5: Die Regeln gelten auch für freiwillige Bremsleuchten.
* @nicht-modelliert 10011384/p19/abs1/satz2: Alle Blinker einer Seite mit einem Schalter.
* @nicht-modelliert 10011384/p19/abs1/satz3: Nicht beide Seiten zugleich.
* @nicht-modelliert 10011384/p19/abs1/satz4: Kontrollleuchte.
* @nicht-modelliert 10011384/p19/abs1a/satz2: Kontrollleuchte der Warnblinkanlage.
* @nicht-modelliert 10011384/p19/abs2: Farbe und Anbau der Blinker.
* @nicht-modelliert 10011384/p19/abs4: Die Regeln gelten auch für freiwillige Blinker.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 14 bis 19 KFG: vorgeschriebene Leuchten an Auto und Anhänger (Bremslichter, Nebelschlussleuchte, Rückfahrscheinwerfer, Rückstrahler, Umriss- und Seitenleuchten, Warnblinkanlage) | `bremslichter_anzahl`, `nebelschlussleuchte_platz`, `anhaenger_leuchten`, `leuchten_nach_groesse`

namespace AustrianLawLean.KFG.Leuchten

open Grundlagen.Wertung (Wertung)
open Fahrzeugarten (ohneAltausnahme)

/-! ### Auto (§ 14) -/

/-- Leuchten vorne am Auto: Zahl der Paare für Abblend- und Fernlicht, Begrenzungsleuchten, Tagfahrleuchten, Abbiegescheinwerfer. -/
structure Vorne where
  abblendlichtPaare : Nat
  fernlichtPaare : Nat
  begrenzungsleuchten : Nat
  tagfahrleuchten : Nat
  abbiegescheinwerfer : Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 1, 1a, 2 und 3: Ist das Auto vorne richtig ausgerüstet? Abblendlicht immer genau ein Paar, Fernlicht nur über 45 km/h Pflicht, zwei Begrenzungsleuchten. Tagfahrlicht und Abbiegelicht sind freiwillig, dann je zwei. Überbreite Fahrzeuge brauchen auf jeder Seite noch eine Begrenzungsleuchte (Abs 7); für sie ist die Funktion nicht gedacht.
    * @key 10011384/p14/abs1/satz1
    * @key 10011384/p14/abs1/satz4
    * @key 10011384/p14/abs1a
    * @key 10011384/p14/abs2/satz1 -/
def vornePflicht (bauartKmh : Nat) (v : Vorne) : Bool :=
  v.abblendlichtPaare == 1 && (decide (1 ≤ v.fernlichtPaare) || decide (bauartKmh ≤ 45)) && v.begrenzungsleuchten == 2 && (v.tagfahrleuchten == 0 || v.tagfahrleuchten == 2) && (v.abbiegescheinwerfer == 0 || v.abbiegescheinwerfer == 2)

/-- Wo eine Leuchte sitzt, von hinten gesehen. -/
inductive Platz where
  | links
  | mitte
  | rechts
  deriving DecidableEq, Repr

/-- § 14 Abs 4a: Sind die Nebelschlussleuchten richtig? Eine: links oder in der Mitte. Zwei: symmetrisch. Mehr sind verboten. `pflicht`: Das Fahrzeug muss eine haben. Das trifft die Klassen M und N, außer sie wurden vor dieser Vorschrift genehmigt (§ 132 Abs 13).
    * @key 10011384/p14/abs4a/satz1
    * @key 10011384/p14/abs4a/satz3
    * @key 10011384/p14/abs4a/satz4 -/
def nebelschlussleuchtenRichtig (pflicht : Bool) : List Platz → Bool
  | [] => !pflicht
  | [p] => p != .rechts
  | [a, b] => (a == .links && b == .rechts) || (a == .rechts && b == .links)
  | _ => false

/-- § 14 Abs 2 Satz 2 und 3: Ist die Zahl der Rückfahrscheinwerfer richtig? Klassen M und N einer oder zwei. Andere Autos dürfen welche haben; eine Zahl nennt das Gesetz für sie nicht.
    * @key 10011384/p14/abs2/satz2
    * @key 10011384/p14/abs2/satz3 -/
def rueckfahrscheinwerferRichtig (klasseMN : Bool) (anzahl : Nat) : Bool := !klasseMN || anzahl == 1 || anzahl == 2

/-- Form eines Rückstrahlers. -/
inductive Form where
  | dreieckSpitzeOben
  | dreieckAnders
  | andere
  deriving DecidableEq, Repr

/-- § 16 Abs 1 Satz 4: Genügt am Anhänger je eine Leuchte statt zwei? Hinter dem Motorrad, wenn er höchstens 80 cm breit ist.
    * @key 10011384/p16/abs1/satz4 -/
def eineLeuchteGenuegt (fuerEinspurig : Bool) (breiteCm : Nat) : Bool := fuerEinspurig && decide (breiteCm ≤ 80)

/-- Fahrzeug, soweit es für die Leuchten hinten zählt. -/
inductive Hinten where
  | auto
  /-- Anhänger. `kleinHinterMotorrad`: `eineLeuchteGenuegt`. `alt`: vor dem 25. Mai 2002 genehmigt, siehe § 132 Abs 22. -/
  | anhaenger (kleinHinterMotorrad : Bool) (alt : Wertung)
  deriving DecidableEq, Repr

/-- Eine gerade Anzahl, mindestens zwei. -/
def paarweise (n : Nat) : Bool := decide (0 < n) && n % 2 == 0

/-- § 14 Abs 4 Satz 1, Abs 5 Satz 1 und 2, § 16 Abs 1 Satz 3 und 4: Sind Schlussleuchten und Rückstrahler hinten richtig? Gerade Anzahl. Am Anhänger müssen die Rückstrahler ein Dreieck mit der Spitze nach oben sein, am Auto dürfen sie kein Dreieck sein. Am kleinen Anhänger hinter dem Motorrad genügt eine Schlussleuchte; bei nur einem Rückstrahler bleibt es dort `offen`.
    * @key 10011384/p14/abs4/satz1
    * @key 10011384/p14/abs5/satz1
    * @key 10011384/p14/abs5/satz2
    * @key 10011384/p16/abs1/satz1
    * @key 10011384/p16/abs1/satz3 -/
def hintenRichtig (h : Hinten) (schlussleuchten rueckstrahler : Nat) (f : Form) : Wertung :=
  match h with
  | .auto => Wertung.ofBool (paarweise schlussleuchten && paarweise rueckstrahler && f == .andere)
  | .anhaenger klein alt => ohneAltausnahme alt (Wertung.und
      (Wertung.ofBool ((paarweise schlussleuchten || (klein && schlussleuchten == 1)) && f == .dreieckSpitzeOben))
      (if klein && rueckstrahler == 1 then .offen else Wertung.ofBool (paarweise rueckstrahler)))

/-- § 14 Abs 6: Ist das Kennzeichen hinten beleuchtet genug? Auf mindestens 20 m ablesbar.
    * @key 10011384/p14/abs6/satz1
    * @key 10011384/p14/abs6/satz2 -/
def kennzeichenLesbar (meter : Nat) : Bool := decide (20 ≤ meter)

/-! ### Nach Größe -/

/-- Pflicht, Erlaubnis oder keine Regel. -/
inductive Regel where
  | pflicht
  | erlaubt
  /-- Dieser Absatz sagt dazu nichts. -/
  | keineAngabe
  deriving DecidableEq, Repr

/-- Fahrzeug, soweit es für Leuchten nach der Größe zählt. -/
inductive Groessenklasse where
  /-- Pkw, Bus oder Lkw (Klassen M und N). -/
  | klasseMN
  /-- Anderer Kraftwagen, etwa eine Zugmaschine. -/
  | andererKraftwagen
  /-- Anhänger. `landwirtschaft25`: landwirtschaftlich und höchstens 25 km/h. -/
  | anhaenger (landwirtschaft25 : Bool)
  deriving DecidableEq, Repr

/-- § 14 Abs 6a und § 16 Abs 4: Umrissleuchten nach der Breite in mm. Pflicht über 2.100 mm bei den Klassen M und N und bei Anhängern; von 1.800 bis 2.100 mm erlaubt. Landwirtschaftliche Anhänger bis 25 km/h und andere Kraftwagen müssen keine haben.
    * @key 10011384/p14/abs6a/satz1
    * @key 10011384/p14/abs6a/satz2
    * @key 10011384/p16/abs4/satz1
    * @key 10011384/p16/abs4/satz2 -/
def umrissleuchten (g : Groessenklasse) (breite : Nat) : Regel :=
  if 2100 < breite then (match g with | .klasseMN | .anhaenger false => .pflicht | .andererKraftwagen | .anhaenger true => .keineAngabe) else if 1800 ≤ breite then .erlaubt else .keineAngabe

/-- § 14 Abs 6b und § 16 Abs 3 Satz 1: Sind Seitenmarkierungsleuchten Pflicht? Über 6 m Länge (in cm) bei den Klassen M und N und bei Anhängern. Nicht bei Fahrgestellen mit Führerhaus (`fahrgestell`) und nicht bei landwirtschaftlichen Anhängern bis 25 km/h.
    * @key 10011384/p14/abs6b/satz1
    * @key 10011384/p16/abs3/satz1 -/
def seitenmarkierungPflicht (g : Groessenklasse) (fahrgestell : Bool) (laenge : Nat) : Bool :=
  decide (600 < laenge) && (match g with | .klasseMN => !fahrgestell | .andererKraftwagen => false | .anhaenger landwirtschaft25 => !landwirtschaft25)

/-- § 14 Abs 5 Satz 4 und § 16 Abs 3 Satz 3: Sind seitliche gelbrote Rückstrahler Pflicht? Am Auto über 6 m Länge (in cm), am Anhänger immer.
    * @key 10011384/p14/abs5/satz4
    * @key 10011384/p16/abs3/satz3 -/
def seitlicheRueckstrahlerPflicht (anhaenger : Bool) (laenge : Nat) : Bool := anhaenger || decide (600 < laenge)

/-- Schweres Fahrzeug für die auffällige Markierung. -/
inductive Schwer where
  /-- Lkw: Höchstmasse in kg. -/
  | lkw (kg : Nat)
  /-- Anhänger: Gesamtmasse in kg. -/
  | anhaenger (kg : Nat)
  deriving DecidableEq, Repr

/-- Auffällige Markierungen. -/
inductive Markierung where
  /-- Hinten der ganze Umriss. -/
  | vollkonturHinten
  /-- Seitlich ein Teil des Umrisses. -/
  | teilkonturSeitlich
  deriving DecidableEq, Repr

/-- § 14 Abs 6c und § 16 Abs 6: Ist die Konturmarkierung Pflicht? Lkw über 7,5 t und Anhänger über 3,5 t. Hinten ab mehr als 2.100 mm Breite, seitlich ab mehr als 6 m Länge (in cm). `ausgenommen`: Fahrgestell, unvollständiges Fahrzeug, Sattelzugfahrzeug oder Anhänger für landwirtschaftliche Zugmaschinen. Bei der Feuerwehr reicht eine Linie. `alt`: Für das Fahrzeug gilt eine Ausnahme des § 132 Abs 29 Z 3, weil es älter ist als diese Vorschrift; dann `offen`.
    * @key 10011384/p14/abs6c/satz1
    * @key 10011384/p14/abs6c/z1
    * @key 10011384/p14/abs6c/z2
    * @key 10011384/p14/abs6c/s1/satz2
    * @key 10011384/p14/abs6c/s1/satz4
    * @key 10011384/p16/abs6/satz1
    * @key 10011384/p16/abs6/z1
    * @key 10011384/p16/abs6/z2
    * @key 10011384/p16/abs6/s1/satz2
    * @key 10011384/p16/abs6/s1/satz4 -/
def konturPflicht (s : Schwer) (ausgenommen feuerwehr : Bool) (alt : Wertung) (breite laenge : Nat) (m : Markierung) : Wertung :=
  ohneAltausnahme alt (Wertung.ofBool ((match s with | .lkw kg => decide (7500 < kg) | .anhaenger kg => decide (3500 < kg)) && !ausgenommen && !feuerwehr &&
    (match m with | .vollkonturHinten => decide (2100 < breite) | .teilkonturSeitlich => decide (600 < laenge))))

/-! ### Anhänger (§ 16) -/

/-- § 16 Abs 2 Satz 1: Sind die Rückstrahler vorne am Anhänger richtig? Zwei weiße, nicht dreieckig.
    * @key 10011384/p16/abs2/satz1 -/
def anhaengerVorneRichtig (weisseRueckstrahler : Nat) (f : Form) : Bool := weisseRueckstrahler == 2 && f == .andere

/-- § 16 Abs 2 Satz 2 und 3: Braucht der Anhänger Begrenzungsleuchten? Über 1,6 m Breite (in cm), außer landwirtschaftlich bis 25 km/h.
    * @key 10011384/p16/abs2/satz2
    * @key 10011384/p16/abs2/satz3 -/
def begrenzungsleuchtenPflicht (landwirtschaft25 : Bool) (breiteCm : Nat) : Bool := decide (160 < breiteCm) && !landwirtschaft25

/-- § 16 Abs 5: Wie viele Rückfahrscheinwerfer braucht der Anhänger mindestens? Über 750 kg einen, über 6 m Länge (in cm) zwei. Hinter landwirtschaftlichen Zugmaschinen keinen. `none`: Es gilt eine Ausnahme des § 132 Abs 29 Z 4 (`alt`: vor dem 1. März 2013 genehmigt) oder das ist nicht geklärt; dann sagt das Modell nichts.
    * @key 10011384/p16/abs5/satz1
    * @key 10011384/p16/abs5/satz2 -/
def rueckfahrscheinwerferAnhaenger (kg laenge : Nat) (fuerTraktor : Bool) (alt : Wertung) : Option Nat :=
  if alt != .nein then none else some (if kg ≤ 750 || fuerTraktor then 0 else if 600 < laenge then 2 else 1)

/-- § 16 Abs 1 Satz 2: Braucht der Anhänger eine Nebelschlussleuchte? Nicht hinter Zugmaschinen.
    * @key 10011384/p16/abs1/satz2 -/
def nebelschlussleuchteAnhaenger (fuerZugmaschine : Bool) : Bool := !fuerZugmaschine

/-! ### Bremslichter und Blinker (§§ 18, 19) -/

/-- Fahrzeug, soweit es für Bremslichter zählt. -/
inductive Bremsfahrzeug where
  /-- Pkw (Klasse M1). `alt`: vor der Pflicht zur dritten Bremsleuchte genehmigt (§ 132 Abs 17). -/
  | pkw (alt : Wertung)
  /-- Anderes mehrspuriges Fahrzeug. -/
  | anderesMehrspurig
  | zugmaschine (kmh : Nat)
  | motorkarren (kmh kg : Nat)
  /-- Einachszugmaschine, fest mit einem Gerät verbunden. -/
  | einachszugmaschine
  | arbeitsmaschine (kmh : Nat)
  /-- Anhänger. `ausgenommen`: landwirtschaftlich bis 25 km/h, so klein, dass das Bremslicht des Autos sichtbar bleibt, oder nur für die langsamen Fahrzeuge der Z 2, 3 und 5 bestimmt. -/
  | anhaenger (ausgenommen : Bool)
  deriving DecidableEq, Repr

/-- § 18 Abs 1 und 2: Wie viele Bremslichter sind Pflicht? Pkw drei, sonst zwei. Langsame Zugmaschinen und Arbeitsmaschinen bis 25 km/h keine. `none`: älterer Pkw, für den die dritte Bremsleuchte nicht oder nicht sicher Pflicht ist.
    * @key 10011384/p18/abs1/satz1
    * @key 10011384/p18/abs2/z2
    * @key 10011384/p18/abs2/z3
    * @key 10011384/p18/abs2/z4
    * @key 10011384/p18/abs2/z5
    * @key 10011384/p18/abs2/z6
    * @key 10011384/p18/abs2/z7
    * @key 10011384/p18/abs2/z8 -/
def bremslichterPflicht : Bremsfahrzeug → Option Nat
  | .pkw alt => if alt == .nein then some 3 else none
  | .anderesMehrspurig => some 2
  | .zugmaschine v | .arbeitsmaschine v => some (if v ≤ 25 then 0 else 2)
  | .motorkarren v kg => some (if v ≤ 25 && kg ≤ 3500 then 0 else 2)
  | .einachszugmaschine => some 0
  | .anhaenger a => some (if a then 0 else 2)

/-- § 18 Abs 1 Satz 2: Dürfen zusätzliche hochgesetzte Bremslichter angebracht sein? Eine in der Mitte oder ein Paar, solange noch keine dritte in der Mitte da ist.
    * @key 10011384/p18/abs1/satz2 -/
def zusatzbremslichtErlaubt (dritteVorhanden : Bool) (zusaetzlich : Nat) : Bool := zusaetzlich == 0 || (!dritteVorhanden && decide (zusaetzlich ≤ 2))

/-- Kraftfahrzeug, soweit es für die Blinker zählt. -/
inductive Blinkerklasse where
  /-- Pkw, Bus oder Lkw. -/
  | klasseMN
  /-- Motorrad, Moped, Mopedauto, Quad. Für sie gilt EU-Recht (§ 15). -/
  | klasseL
  | andere
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Satz 1 und Abs 1a: Was braucht das Kraftfahrzeug beim Blinken? Alle außer Klasse L Blinker, Klassen M und N auch seitliche, mehrspurige eine Warnblinkanlage. Für Klasse L gilt EU-Recht, dort bleibt es `offen`.
    * @key 10011384/p19/abs1/satz1
    * @key 10011384/p19/abs1a/satz1 -/
def blinkerRichtig (k : Blinkerklasse) (mehrspurig blinker seitlich warnblinkanlage : Bool) : Wertung :=
  if k == .klasseL then .offen else Wertung.ofBool (blinker && (k != .klasseMN || seitlich) && (!mehrspurig || warnblinkanlage))

/-- § 19 Abs 3: Braucht der Anhänger hinten Blinker? Nicht, wenn er so klein ist, dass die Blinker des Autos sichtbar bleiben.
    * @key 10011384/p19/abs3 -/
def anhaengerBlinkerPflicht (autoblinkerSichtbar : Bool) : Bool := !autoblinkerSichtbar

/-! ### Sätze -/

/-- **Vorne:** Bis 45 km/h ist kein Fernlicht nötig. Tagfahrleuchten sind freiwillig, aber nur als Paar. -/
theorem leuchten_vorne :
    vornePflicht 180 ⟨1, 1, 2, 2, 0⟩ = true ∧ vornePflicht 180 ⟨1, 0, 2, 2, 0⟩ = false ∧ vornePflicht 45 ⟨1, 0, 2, 0, 0⟩ = true ∧ vornePflicht 46 ⟨1, 0, 2, 0, 0⟩ = false ∧ vornePflicht 180 ⟨0, 1, 2, 0, 0⟩ = false ∧ vornePflicht 180 ⟨2, 1, 2, 0, 0⟩ = false ∧
    vornePflicht 180 ⟨1, 1, 1, 0, 0⟩ = false ∧ vornePflicht 180 ⟨1, 1, 2, 1, 0⟩ = false ∧ vornePflicht 180 ⟨1, 1, 2, 0, 1⟩ = false ∧ vornePflicht 180 ⟨1, 1, 2, 0, 2⟩ = true := by decide

/-- **Nebelschlussleuchte und Rückfahrscheinwerfer:** eine oder zwei. Eine einzelne Nebelschlussleuchte darf nicht rechts sitzen. -/
theorem nebelschlussleuchte_platz :
    nebelschlussleuchtenRichtig true [.links] = true ∧ nebelschlussleuchtenRichtig true [.mitte] = true ∧ nebelschlussleuchtenRichtig true [.rechts] = false ∧ nebelschlussleuchtenRichtig true [.links, .rechts] = true ∧ nebelschlussleuchtenRichtig true [.rechts, .links] = true ∧ nebelschlussleuchtenRichtig true [.links, .mitte] = false ∧ nebelschlussleuchtenRichtig true [.mitte, .rechts] = false ∧ nebelschlussleuchtenRichtig true [.rechts, .mitte] = false ∧ nebelschlussleuchtenRichtig true [.links, .links] = false ∧
    nebelschlussleuchtenRichtig true [.links, .mitte, .rechts] = false ∧ nebelschlussleuchtenRichtig true [] = false ∧ nebelschlussleuchtenRichtig false [] = true ∧
    rueckfahrscheinwerferRichtig true 1 = true ∧ rueckfahrscheinwerferRichtig true 2 = true ∧ rueckfahrscheinwerferRichtig true 0 = false ∧ rueckfahrscheinwerferRichtig true 3 = false ∧ rueckfahrscheinwerferRichtig false 0 = true := by decide

/-- **Hinten:** Rote Dreiecke gehören an den Anhänger, Spitze nach oben. Am Auto sind sie verboten. Am kleinen Anhänger hinter dem Motorrad genügt ein Schlusslicht. Für alte Anhänger bleibt es offen. -/
theorem rueckstrahler_dreieck :
    hintenRichtig (.anhaenger false .nein) 2 2 .dreieckSpitzeOben = .ja ∧ hintenRichtig (.anhaenger false .nein) 2 2 .dreieckAnders = .nein ∧ hintenRichtig (.anhaenger false .nein) 2 2 .andere = .nein ∧ hintenRichtig (.anhaenger false .nein) 1 2 .dreieckSpitzeOben = .nein ∧ hintenRichtig (.anhaenger false .nein) 2 1 .dreieckSpitzeOben = .nein ∧
    hintenRichtig (.anhaenger (eineLeuchteGenuegt true 80) .nein) 1 2 .dreieckSpitzeOben = .ja ∧ hintenRichtig (.anhaenger true .nein) 1 1 .dreieckSpitzeOben = .offen ∧ hintenRichtig (.anhaenger true .nein) 2 2 .dreieckSpitzeOben = .ja ∧ hintenRichtig (.anhaenger true .nein) 0 2 .dreieckSpitzeOben = .nein ∧ hintenRichtig (.anhaenger true .nein) 1 0 .dreieckSpitzeOben = .nein ∧ hintenRichtig (.anhaenger true .nein) 1 1 .andere = .nein ∧
    hintenRichtig (.anhaenger false .ja) 2 2 .dreieckAnders = .offen ∧ hintenRichtig .auto 2 2 .andere = .ja ∧ hintenRichtig .auto 2 2 .dreieckSpitzeOben = .nein ∧
    hintenRichtig .auto 1 2 .andere = .nein ∧ hintenRichtig .auto 2 1 .andere = .nein ∧ hintenRichtig .auto 0 2 .andere = .nein ∧ hintenRichtig .auto 2 0 .andere = .nein ∧ hintenRichtig .auto 4 4 .andere = .ja ∧ kennzeichenLesbar 20 = true ∧ kennzeichenLesbar 19 = false := by decide

/-- **Nach Größe:** Umrissleuchten über 2,10 m Breite, Seitenmarkierung über 6 m Länge, Konturmarkierung bei Lkw über 7,5 t und Anhängern über 3,5 t. Eine Zugmaschine braucht auch über 2,10 m keine Umrissleuchten. -/
theorem leuchten_nach_groesse :
    umrissleuchten .klasseMN 2101 = .pflicht ∧ umrissleuchten .klasseMN 2100 = .erlaubt ∧ umrissleuchten .klasseMN 1800 = .erlaubt ∧ umrissleuchten .klasseMN 1799 = .keineAngabe ∧ umrissleuchten .andererKraftwagen 2200 = .keineAngabe ∧ umrissleuchten (.anhaenger false) 2101 = .pflicht ∧ umrissleuchten (.anhaenger true) 2101 = .keineAngabe ∧
    seitenmarkierungPflicht .klasseMN false 601 = true ∧ seitenmarkierungPflicht .klasseMN false 600 = false ∧ seitenmarkierungPflicht .klasseMN true 601 = false ∧ seitenmarkierungPflicht .andererKraftwagen false 700 = false ∧ seitenmarkierungPflicht (.anhaenger false) false 601 = true ∧ seitenmarkierungPflicht (.anhaenger true) false 601 = false ∧ seitlicheRueckstrahlerPflicht false 601 = true ∧ seitlicheRueckstrahlerPflicht false 600 = false ∧ seitlicheRueckstrahlerPflicht true 200 = true ∧
    konturPflicht (.lkw 7501) false false .nein 2101 601 .vollkonturHinten = .ja ∧ konturPflicht (.lkw 7500) false false .nein 2101 601 .vollkonturHinten = .nein ∧ konturPflicht (.anhaenger 3501) false false .nein 2101 601 .teilkonturSeitlich = .ja ∧ konturPflicht (.anhaenger 3500) false false .nein 2101 601 .teilkonturSeitlich = .nein ∧
    konturPflicht (.lkw 9000) false false .nein 2100 601 .vollkonturHinten = .nein ∧ konturPflicht (.lkw 9000) false false .nein 2101 600 .teilkonturSeitlich = .nein ∧ konturPflicht (.lkw 9000) true false .nein 2101 601 .vollkonturHinten = .nein ∧ konturPflicht (.lkw 9000) false true .nein 2101 601 .vollkonturHinten = .nein ∧ konturPflicht (.lkw 9000) false false .ja 2101 601 .vollkonturHinten = .offen := by decide

/-- **Anhänger:** Rückfahrscheinwerfer über 750 kg, zwei über 6 m Länge. Hinter dem Motorrad genügt bis 80 cm Breite je eine Leuchte. Für Anhänger aus der Zeit vor März 2013 nennt das Modell keine Zahl. -/
theorem anhaenger_leuchten :
    rueckfahrscheinwerferAnhaenger 750 700 false .nein = some 0 ∧ rueckfahrscheinwerferAnhaenger 751 600 false .nein = some 1 ∧ rueckfahrscheinwerferAnhaenger 751 601 false .nein = some 2 ∧ rueckfahrscheinwerferAnhaenger 9000 700 true .nein = some 0 ∧ rueckfahrscheinwerferAnhaenger 9000 700 false .ja = none ∧ rueckfahrscheinwerferAnhaenger 9000 700 false .offen = none ∧ eineLeuchteGenuegt true 80 = true ∧ eineLeuchteGenuegt true 81 = false ∧ eineLeuchteGenuegt false 80 = false ∧
    anhaengerVorneRichtig 2 .andere = true ∧ anhaengerVorneRichtig 1 .andere = false ∧ anhaengerVorneRichtig 2 .dreieckSpitzeOben = false ∧ begrenzungsleuchtenPflicht false 161 = true ∧ begrenzungsleuchtenPflicht false 160 = false ∧ begrenzungsleuchtenPflicht true 161 = false ∧ nebelschlussleuchteAnhaenger true = false ∧ nebelschlussleuchteAnhaenger false = true := by decide

/-- **Bremslichter:** neuerer Pkw drei, andere zwei, langsame Zugmaschinen und Arbeitsmaschinen keine. -/
theorem bremslichter_anzahl :
    bremslichterPflicht (.pkw .nein) = some 3 ∧ bremslichterPflicht (.pkw .ja) = none ∧ bremslichterPflicht .anderesMehrspurig = some 2 ∧ bremslichterPflicht (.zugmaschine 25) = some 0 ∧ bremslichterPflicht (.zugmaschine 26) = some 2 ∧ bremslichterPflicht (.arbeitsmaschine 25) = some 0 ∧ bremslichterPflicht (.motorkarren 25 3500) = some 0 ∧ bremslichterPflicht (.motorkarren 25 3501) = some 2 ∧ bremslichterPflicht (.motorkarren 26 3500) = some 2 ∧
    bremslichterPflicht .einachszugmaschine = some 0 ∧ bremslichterPflicht (.anhaenger true) = some 0 ∧ bremslichterPflicht (.anhaenger false) = some 2 ∧ zusatzbremslichtErlaubt false 1 = true ∧ zusatzbremslichtErlaubt false 2 = true ∧ zusatzbremslichtErlaubt false 3 = false ∧ zusatzbremslichtErlaubt true 1 = false ∧ zusatzbremslichtErlaubt true 0 = true := by decide

/-- **Blinker:** Am Auto auch seitlich und mit Warnblinkanlage. Kleine Anhänger brauchen keine, wenn die des Autos sichtbar bleiben. Für Motorräder und Mopeds antwortet das Modell nicht. -/
theorem blinker_warnblinkanlage :
    blinkerRichtig .klasseMN true true true true = .ja ∧ blinkerRichtig .klasseMN true true false true = .nein ∧ blinkerRichtig .klasseMN true true true false = .nein ∧ blinkerRichtig .klasseMN true false true true = .nein ∧ blinkerRichtig .andere true true false true = .ja ∧ blinkerRichtig .andere false true false false = .ja ∧ blinkerRichtig .klasseL true false false false = .offen ∧ anhaengerBlinkerPflicht true = false ∧ anhaengerBlinkerPflicht false = true := by decide

end AustrianLawLean.KFG.Leuchten
