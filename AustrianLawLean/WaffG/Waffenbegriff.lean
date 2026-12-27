import AustrianLawLean.WaffG.Kategorien
import AustrianLawLean.Grundlagen.Datum

/-!
# Was ist eine Waffe, was eine Schusswaffe? (§§ 1 bis 5 WaffG)

Fassung: RIS, Waffengesetz 1996 (Gesetzesnummer `10006016`), geltende Fassung am 27. Dezember 2026. § 1 (`NOR12066038`), § 3 (`NOR12066040`), § 4 (`NOR12066041`) in Kraft ab 1. Juli 1997. § 2 (`NOR40271894`), § 3b (`NOR40271895`), § 5 (`NOR40271896`) in Kraft ab 28. April 2026. § 3a (`NOR40211238`) in Kraft ab 14. Dezember 2019.

* **Waffe:** ist, was seinem Wesen nach dazu gemacht ist, Menschen angriffs- oder abwehrunfähig zu machen, oder was bei Jagd oder Schießsport zum Schießen dient.
* **Schusswaffe:** verschießt feste Körper durch einen Lauf in eine bestimmbare Richtung. Wesentliche Teile wie Lauf oder Griffstück zählen mit.
* **Gleichgestellt** sind Gegenstände, die wie eine Schusswaffe aussehen und sich umbauen lassen, und manche Schreckschusswaffen ab 14. September 2018.
* **Munition** ist nur, was fertig zum Schießen ist.

Welche Schusswaffe in welche Kategorie fällt (§ 2 Abs 1 Z 1 bis 3), steht in `WaffG.Kategorien`.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH, des VfGH und der Landesverwaltungsgerichte nach §§ 1 bis 5 WaffG.

* **VwGH 2005/03/0068** (Dokumentnummer `JWR_2005030068_20060912X02`): Es kommt »auf die objektive Zweckwidmung an«. Ein Schlachtschussapparat ist deshalb keine Waffe, auch wenn man damit verletzen kann.
* **OGH RS0122916** (zuletzt 15 Os 85/25a, 10. September 2025): Beim Raub nach § 143 StGB gilt ein weiterer Waffenbegriff. Dort zählen auch Gegenstände, die Waffen »nach ihrer Anwendbarkeit und Wirkung gleichkommen«.
* **OGH RS0081899** (zum alten Waffengesetz)**:** »Eine zum Verfeuern von Platzpatronen eingerichtete Schreckschusspistole ist eine Waffe«. **OGH RS0081888** zur Gaspistole: Waffe, aber keine Schusswaffe (zum Waffengesetz 1967).
* **VwGH 2013/03/0103** (Dokumentnummer `JWR_2013030103_20131128X04`): Auch auf ein Gewehr, das nicht funktioniert, sind »die Bestimmungen des WaffG 1996 anzuwenden«.
* **OGH RS0081951:** »Eine Maschinenpistole mit einer Länge von 61 cm ist keine Faustfeuerwaffe.«
* **LVwG Tirol LVwG-2023/26/0072-4** (`ECLI:AT:LVWGTI:2023:LVwG.2023.26.0072.4`): Eine Druckluftfederpistole ist »kein Spielzeug«, sondern eine Schusswaffe. »Die Stahlkugelmunition selbst fällt nicht unter die Bestimmungen des WaffG.«
* **VwGH Ra 2024/03/0017** (`ECLI:AT:VWGH:2025:RA2024030017.L05`): Die Pflicht zur sicheren Verwahrung erfasst eine Schreckschusswaffe nach § 3b nicht. Wer sie sorglos liegen lässt, kann trotzdem als nicht verlässlich gelten.
* **LVwG Niederösterreich LVwG-AV-1270/001-2019** (`ECLI:AT:LVWGNI:2021:LVwG.AV.1270.001.2019`): Ein Pfefferspray ist »jedenfalls als Waffe« anzusehen, auch wenn man ihn Tierabwehrspray nennt.

## Befunde

* **Pfefferspray ist eine Waffe** (`waffg_waffe_bestimmung`), aber keine Schusswaffe (`waffg_pfefferspray_keine_schusswaffe`). Ein Küchenmesser ist keine, auch wenn jemand damit droht.
* **Ein Griffstück zählt wie eine ganze Pistole** (`waffg_teile`), wenn es verwendbar ist. Eine Schraube oder ein Magazin nicht.
* **Kaputt reicht nicht** (`waffg_kaputt_reicht_nicht`): Eine defekte Schusswaffe bleibt eine Schusswaffe. Auch eine deaktivierte bleibt es in der Regel, sie fällt dann in Kategorie C.
* **Schreckschusspistolen** (`waffg_schreckschuss`): Wer sie ab dem 14. September 2018 ohne die Vorgaben der EU herstellt oder einführt, hat eine Schusswaffe. Ältere sind es auch, wenn sie wie eine Schusswaffe aussehen und sich umbauen lassen.
* **Ein Umbau macht nichts milder** (`waffg_umbau_nie_milder`): Eine verbotene Waffe bleibt verboten, auch wenn sie nachher weniger kann. Nur wer sie nach § 42b deaktivieren lässt, bekommt eine mildere Kategorie.
* **Leere Hülsen, Bleikugeln und Knallpatronen sind keine Munition** (`waffg_munition`).

## Auslegung

* **Knallpatronen:** Nach der Regierungsvorlage 1996 (ErläutRV 457 BlgNR XX. GP) ist das Geschoss allein ‚an sich noch nicht gefährlich‘ und soll keine Munition mehr sein, ‚dasselbe gilt auch für Knallpatronen‘. § 11 Abs 1 nennt sie deshalb eigens. OGH RS0081958 sagte 1989 zum alten Gesetz noch das Gegenteil.
* **Teile:** Welche Teile den genannten ‚entsprechen‘, sagt das Gesetz nur mit dem Beispiel Griffstück. Schrauben gehören nach dem Ausschussbericht (AB 204 BlgNR XXVIII. GP) nicht dazu, Magazine nach den Erläuterungen von 2018 (ErläutRV 379 BlgNR XXVI. GP) auch nicht. Gehäuseober- und Gehäuseunterteil eines Gewehrs sind beide wesentlich.
* **Umbaubar:** Nach dem Ausschussbericht müssen ‚stets beide Voraussetzungen‘ vorliegen, Aussehen und Eignung. Eine Böllerkanone sieht nicht wie eine Schusswaffe aus und fällt nicht darunter.
* **Salutwaffen:** Sie waren Schusswaffen, und ein Umbau ändert die Kategorie nicht. Das Modell behandelt sie deshalb weiter als Schusswaffen.
* **Umbau in eine höhere Kategorie:** ‚Höher‘ heißt strenger, also A vor B vor C.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung ab 28. April 2026 wieder. Davor nannte § 2 Abs 2 Griffstücke nicht, und Bestandteile zählten nur, wenn sie beim Schuss unter Gasdruck stehen. Neu ist auch, dass umbaubare Gegenstände als Schusswaffe gelten (§ 2 Abs 4 Satz 1 und 2). Wer solche Teile schon hatte, findet die Übergangsregeln in § 58 Abs 23 bis 28.

## Nicht modelliert

* Ob ein bestimmter Gegenstand seinem Wesen nach eine Waffe ist. Das ist eine Eingabe.
* Der Inhalt der Kriegsmaterialverordnung und des Kriegsmaterialgesetzes sowie der technischen Vorgaben der EU.
* Wie eine Waffe deaktiviert und gekennzeichnet wird (§ 42b), die Pflicht zur Meldung von Salutwaffen und Teilen (§ 58) und die minderwirksamen Waffen (§ 45).

@nicht-modelliert p2/abs1/z1: Kategorie A, gerechnet in `WaffG.Kategorien`
@nicht-modelliert p2/abs1/z2: Kategorie B, gerechnet in `WaffG.Kategorien`
@nicht-modelliert p2/abs1/z3: Kategorie C, gerechnet in `WaffG.Kategorien`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 3a, 3b, 4, 5 WaffG, VwGH 2005/03/0068, 2013/03/0103, OGH RS0122916, RS0081951, LVwG Tirol 2023/26/0072-4 | `waffg_waffe_bestimmung`, `waffg_pfefferspray_keine_schusswaffe`, `waffg_teile`, `waffg_teile_wesentlich`, `waffg_umbaubar`, `waffg_schreckschuss`, `waffg_kaputt_reicht_nicht`, `waffg_faustfeuerwaffe_grenze`, `waffg_umbau_nie_milder`, `waffg_umbau_beispiele`, `waffg_munition`, `waffg_kriegsmaterial`

namespace AustrianLawLean.WaffG.Waffenbegriff

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Kategorien (Kategorie Schusswaffe kategorie)

/-! ### Waffe (§ 1) -/

/-- Wozu ein Gegenstand seinem Wesen nach bestimmt ist. Es zählt die Bauart, nicht was jemand damit vorhat. -/
structure Bestimmung where
  /-- Er soll Menschen durch unmittelbare Einwirkung angriffs- oder abwehrunfähig machen oder schwächen (Z 1). -/
  gegenMenschen : Wertung
  /-- Er dient bei der Jagd oder beim Schießsport zum Schießen (Z 2). -/
  jagdOderSport : Wertung
  deriving DecidableEq, Repr

/-- § 1: Ist der Gegenstand eine Waffe? Eine der zwei Bestimmungen genügt.
    * @key p1 -/
def Bestimmung.istWaffe (b : Bestimmung) : Wertung := oder b.gegenMenschen b.jagdOderSport

/-- Küchenmesser, Baseballschläger, Schlachtschussapparat: Sie können verletzen, sind aber nicht gegen Menschen gemacht. -/
def alltagsgegenstand : Bestimmung := { gegenMenschen := nein, jagdOderSport := nein }

/-- Pfefferspray und Dolch: gegen Menschen bestimmt, nicht zum Schießen. -/
def abwehrmittel : Bestimmung := { gegenMenschen := ja, jagdOderSport := nein }

/-- Ein Jagdgewehr: gebaut für die Jagd, nicht gegen Menschen. -/
def jagdgewehr : Bestimmung := { gegenMenschen := nein, jagdOderSport := ja }

/-! ### Schusswaffe (§§ 2, 3a, 3b) -/

/-- Bestandteile einer Schusswaffe (§ 2 Abs 2). -/
inductive Teil where
  | lauf | trommel | verschluss | rahmen | gehaeuse | griffstueck
  /-- Schraube, Magazin, Zielfernrohr und Ähnliches. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Satz 2: Ist der Teil ein wesentlicher Bestandteil?
    * @key p2/abs2/satz2 -/
def Teil.wesentlich : Teil → Bool
  | .sonstiges => false
  | _ => true

/-- Was vor einem liegt. -/
inductive Ding where
  /-- Verschießt etwas. `waffe`: ist eine Waffe (§ 1). `festeKoerper`: Kugeln, Schrot, Pfeile, nicht nur Gas oder Flüssigkeit. -/
  | schiesst (waffe : Wertung) (festeKoerper durchLauf bestimmbareRichtung : Bool)
  /-- Einzelner Teil. `eingebaut`: Er steckt schon in einem anderen Gegenstand. -/
  | bestandteil (teil : Teil) (verwendungsfaehig kriegsmaterial eingebaut : Bool)
  /-- Schusswaffe, die gerade nicht schießt, etwa weil sie kaputt oder verrostet ist. -/
  | defekt
  /-- Schusswaffe, nach § 42b dauerhaft unbrauchbar gemacht und so gekennzeichnet. `schwereWaffe`: Panzerabwehrwaffe oder Maschinenkanone (§ 1 Art. I Z 1 lit. b der Kriegsmaterialverordnung). -/
  | deaktiviert (schwereWaffe : Bool)
  /-- Kein Schießgerät, aber vielleicht umbaubar. `siehtAusWieSchusswaffe`, `geeignetZumUmbau`: nach Bauweise oder Material, sodass er mit Treibladung schießt. -/
  | umbaubar (siehtAusWieSchusswaffe geeignetZumUmbau : Wertung)
  /-- Frühere Schusswaffe, umgebaut nur für Knallpatronen, Gas oder Flüssigkeit (§ 3a). -/
  | salutwaffe
  /-- Von Anfang an nur für Knallpatronen, Gas oder Flüssigkeit erzeugt (§ 3b). `seit`: in der EU hergestellt oder in die EU eingeführt am. `entsprichtEu`: hält die technischen Vorgaben der EU gegen den Umbau ein.
      `umbau`: sieht wie eine Schusswaffe aus und lässt sich umbauen (§ 2 Abs 4). -/
  | schreckschuss (seit : Datum) (entsprichtEu : Bool) (umbau : Wertung)
  deriving DecidableEq, Repr

/-- Ab diesem Tag gelten für Schreckschusswaffen die technischen Vorgaben der EU (§ 3b Abs 2). -/
def stichtagSchreckschuss : Datum := ⟨2018, 9, 14⟩

/-- §§ 2, 3a, 3b: Gelten die Regeln über Schusswaffen?
    * @key p2/abs1/satz1
    * @key p2/abs2/satz1
    * @key p2/abs3
    * @key p2/abs4/satz1-2
    * @key p3a
    * @key p3b -/
def Ding.alsSchusswaffe : Ding → Wertung
  | .schiesst waffe fest lauf richtung => und waffe (ofBool (fest && lauf && richtung))
  | .bestandteil teil verwendungsfaehig kriegsmaterial _ => ofBool (teil.wesentlich && verwendungsfaehig && !kriegsmaterial)
  | .defekt => ja
  | .deaktiviert schwereWaffe => ofBool (!schwereWaffe)
  | .umbaubar aussehen eignung => und aussehen eignung
  | .salutwaffe => ja
  | .schreckschuss seit entspricht umbau => oder (ofBool (!Datum.lt seit stichtagSchreckschuss && !entspricht)) umbau

/-- § 3: Ist die Schusswaffe eine Faustfeuerwaffe? Es zählt die ganze Waffe, nicht nur der Lauf.
    `treibmittel`: Ein verbrennendes Treibmittel treibt das Geschoss an, nicht Druckluft oder CO2.
    * @key p3 -/
def faustfeuerwaffe (treibmittel : Bool) (laengeMm : Nat) : Bool := treibmittel && decide (laengeMm ≤ 600)

/-! ### Umbau (§ 2 Abs 4) -/

/-- Die drei Kategorien nach ihrer Strenge, A vor B vor C. -/
def strenge : Kategorie → Nat
  | .a => 2
  | .b => 1
  | .c => 0

/-- § 2 Abs 4 Satz 3 und 4: Kategorie nach einem Umbau. Sie steigt mit, sinkt aber nicht, außer die Waffe wird nach § 42b deaktiviert.
    * @key p2/abs4/satz3-4 -/
def nachUmbau (deaktivierung : Bool) (vorher nachher : Kategorie) : Kategorie :=
  if deaktivierung || strenge vorher < strenge nachher then nachher else vorher

/-! ### Munition und Kriegsmaterial (§§ 4, 5) -/

/-- Was man in eine Schusswaffe lädt, ganz oder in Teilen. -/
inductive Ladung where
  /-- Fertige Patrone mit Geschoss und Pulver. -/
  | patrone
  /-- Einzelnes Geschoss, leere Hülse oder loses Pulver. -/
  | einzelteil
  /-- Patrone ohne Geschoss, die nur knallt. -/
  | knallpatrone
  deriving DecidableEq, Repr

/-- § 4: Ist das Munition? Sie muss fertig zum Verwenden und für Schusswaffen bestimmt sein.
    * @key p4 -/
def Ladung.istMunition : Ladung → Bool
  | .patrone => true
  | .einzelteil => false
  | .knallpatrone => false

/-- Gegenstände rund um die Kriegsmaterialverordnung von 1977. -/
inductive Militaerisch where
  /-- Steht in der Verordnung. `halbautomatischesGewehr`: halbautomatischer Karabiner oder halbautomatisches Gewehr. -/
  | inVerordnung (halbautomatischesGewehr : Bool)
  /-- Rahmen, Gehäuse oder Griffstück von Kriegsmaterial. `schwereWaffe`: von einer Panzerabwehrwaffe oder Maschinenkanone (lit. b). -/
  | rahmenOderGehaeuse (schwereWaffe : Bool)
  /-- Leere Hülse verschossener Munition. -/
  | leereHuelse
  /-- Lauf oder Verschluss (lit. c). `deaktiviert`: nach § 42b. -/
  | laufOderVerschluss (deaktiviert : Bool)
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 2: Ist das Kriegsmaterial nach dem Waffengesetz?
    * @key p5/abs1
    * @key p5/abs2 -/
def Militaerisch.kriegsmaterial : Militaerisch → Bool
  | .inVerordnung halbautomatisch => !halbautomatisch
  | .rahmenOderGehaeuse schwer => !schwer
  | .leereHuelse => false
  | .laufOderVerschluss deaktiviert => !deaktiviert

/-- § 5 Abs 3: Ist es Kriegsmaterial nach dem Kriegsmaterialgesetz? Das richtet sich nur nach der Verordnung. Für Rahmen, Hülsen und deaktivierte Läufe prüft das Modell sie nicht.
    * @key p5/abs3 -/
def Militaerisch.kriegsmaterialgesetz : Militaerisch → Wertung
  | .inVerordnung _ => ja
  | _ => offen

/-! ### Sätze -/

/-- Befund: Pfefferspray ist eine Waffe, ein Küchenmesser nicht. Ein Jagdgewehr ist eine Waffe, obwohl es nicht gegen Menschen gebaut ist. -/
theorem waffg_waffe_bestimmung :
    abwehrmittel.istWaffe = ja ∧ alltagsgegenstand.istWaffe = nein ∧ jagdgewehr.istWaffe = ja ∧
    ({ gegenMenschen := offen, jagdOderSport := nein } : Bestimmung).istWaffe = offen := by
  decide

/-- Pfefferspray ist eine Waffe, aber keine Schusswaffe: Es verschießt keine festen Körper. -/
theorem waffg_pfefferspray_keine_schusswaffe :
    (Ding.schiesst abwehrmittel.istWaffe false false true).alsSchusswaffe = nein ∧
    (Ding.schiesst jagdgewehr.istWaffe true true true).alsSchusswaffe = ja ∧
    (Ding.schiesst jagdgewehr.istWaffe true false true).alsSchusswaffe = nein ∧
    (Ding.schiesst jagdgewehr.istWaffe true true false).alsSchusswaffe = nein ∧
    (Ding.schiesst alltagsgegenstand.istWaffe true true true).alsSchusswaffe = nein := by
  decide

/-- Befund: Ein brauchbarer Lauf oder ein Griffstück zählt wie eine ganze Schusswaffe, auch eingebaut. Eine Schraube nicht, ein unbrauchbarer Lauf auch nicht. -/
theorem waffg_teile (eingebaut : Bool) :
    (Ding.bestandteil .lauf true false eingebaut).alsSchusswaffe = ja ∧ (Ding.bestandteil .griffstueck true false eingebaut).alsSchusswaffe = ja ∧
    (Ding.bestandteil .sonstiges true false eingebaut).alsSchusswaffe = nein ∧ (Ding.bestandteil .lauf false false eingebaut).alsSchusswaffe = nein ∧
    (Ding.bestandteil .lauf true true eingebaut).alsSchusswaffe = nein := by
  cases eingebaut <;> decide

/-- Jeder genannte Teil ist wesentlich, alles andere nicht. -/
theorem waffg_teile_wesentlich (t : Teil) : t.wesentlich = true ↔ t ≠ .sonstiges := by
  cases t <;> decide

/-- Befund: Für die Umbaubarkeit braucht es beides, das Aussehen und die Eignung. -/
theorem waffg_umbaubar :
    (Ding.umbaubar ja ja).alsSchusswaffe = ja ∧ (Ding.umbaubar nein ja).alsSchusswaffe = nein ∧ (Ding.umbaubar ja nein).alsSchusswaffe = nein ∧
    (Ding.umbaubar ja offen).alsSchusswaffe = offen := by
  decide

/-- Befund: Eine Schreckschusspistole gilt als Schusswaffe, wenn sie ab dem 14. September 2018 kam und die EU-Vorgaben nicht einhält. Ist sie umbaubar, gilt sie auch sonst als eine. Eine Salutwaffe bleibt immer eine. -/
theorem waffg_schreckschuss :
    (Ding.schreckschuss ⟨2018, 9, 14⟩ false nein).alsSchusswaffe = ja ∧ (Ding.schreckschuss ⟨2018, 9, 13⟩ false nein).alsSchusswaffe = nein ∧
    (Ding.schreckschuss ⟨2024, 1, 1⟩ true nein).alsSchusswaffe = nein ∧ (Ding.schreckschuss ⟨1995, 12, 31⟩ false nein).alsSchusswaffe = nein ∧
    (Ding.schreckschuss ⟨2010, 1, 1⟩ false ja).alsSchusswaffe = ja ∧ (Ding.schreckschuss ⟨2010, 1, 1⟩ false offen).alsSchusswaffe = offen ∧
    Ding.salutwaffe.alsSchusswaffe = ja := by
  decide

/-- Befund: Eine kaputte Schusswaffe bleibt eine Schusswaffe, auch eine deaktivierte. Nur schwere Waffen wie Panzerabwehrrohre fallen durch die Deaktivierung ganz heraus. -/
theorem waffg_kaputt_reicht_nicht :
    Ding.defekt.alsSchusswaffe = ja ∧ (Ding.deaktiviert false).alsSchusswaffe = ja ∧ (Ding.deaktiviert true).alsSchusswaffe = nein := by
  decide

/-- § 3: Die Grenze liegt bei 60 cm Gesamtlänge. Eine Luftdruckpistole ist keine Faustfeuerwaffe. -/
theorem waffg_faustfeuerwaffe_grenze :
    faustfeuerwaffe true 600 = true ∧ faustfeuerwaffe true 601 = false ∧ faustfeuerwaffe false 200 = false := by
  decide

/-- Befund: Ein Umbau macht die Kategorie nie milder, solange er keine Deaktivierung ist. -/
theorem waffg_umbau_nie_milder (vorher nachher : Kategorie) :
    strenge vorher ≤ strenge (nachUmbau false vorher nachher) ∧ strenge nachher ≤ strenge (nachUmbau false vorher nachher) := by
  cases vorher <;> cases nachher <;> decide

/-- Eine vollautomatische Waffe bleibt in Kategorie A, wenn sie nur noch halbautomatisch schießt. Aus B wird A, wenn sie nach dem Umbau verboten ist. Nur die Deaktivierung führt zu C. -/
theorem waffg_umbau_beispiele :
    nachUmbau false .a (kategorie { halbautomatisch := true, zentralfeuer := true, magazin := 10 }) = .a ∧
    nachUmbau false (kategorie { halbautomatisch := true, zentralfeuer := true, magazin := 10 }) (kategorie { sonstigeVerbotsmerkmale := true }) = .a ∧
    nachUmbau false .c .b = .b ∧ nachUmbau false .c .c = .c ∧ nachUmbau true .a .c = .c ∧ nachUmbau false .a .c = .a ∧ kategorie { sonstigeVerbotsmerkmale := true, deaktiviert := true } = .c := by
  decide

/-- Befund: Eine Bleikugel oder leere Hülse ist keine Munition, eine Knallpatrone auch nicht. -/
theorem waffg_munition (l : Ladung) : l.istMunition = true ↔ l = .patrone := by
  cases l <;> decide

/-- Befund: Halbautomatische Gewehre sind nach dem Waffengesetz kein Kriegsmaterial, nach dem Kriegsmaterialgesetz aber schon, wenn sie in der Verordnung stehen. -/
theorem waffg_kriegsmaterial :
    (Militaerisch.inVerordnung true).kriegsmaterial = false ∧ (Militaerisch.inVerordnung true).kriegsmaterialgesetz = ja ∧ (Militaerisch.inVerordnung false).kriegsmaterial = true ∧
    (Militaerisch.rahmenOderGehaeuse false).kriegsmaterial = true ∧ (Militaerisch.rahmenOderGehaeuse true).kriegsmaterial = false ∧
    Militaerisch.leereHuelse.kriegsmaterial = false ∧ (Militaerisch.laufOderVerschluss true).kriegsmaterial = false ∧ (Militaerisch.laufOderVerschluss false).kriegsmaterial = true ∧
    (Militaerisch.rahmenOderGehaeuse false).kriegsmaterialgesetz = offen := by
  decide

end AustrianLawLean.WaffG.Waffenbegriff
