import AustrianLawLean.GewO.Unfallbetrieb84b

/-!
# Gewerbeordnung: Mengenschwellen für Betriebe mit Gefahr schwerer Unfälle (Anlage 5 GewO 1994)

Ab bestimmten Mengen gefährlicher Stoffe gelten die strengeren Regeln für Betriebe mit Gefahr schwerer Unfälle (§§ 84a ff). Es gibt eine ‚untere‘ und eine ‚obere‘ Klasse. Teil 1 nennt Schwellen je
Gefahrenkategorie, Teil 2 je namentlich angeführtem Stoff. Das Modul rechnet in Kilogramm (1 t = 1 000 kg), sodass alle Schwellen ganze Zahlen sind.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): Anlage 5 (`NOR40177523`) seit 29. Dezember 2015. Vor diesem Tag gibt das Modul keine Antwort.

Zitate:
* **Anlage 5 GewO** (`NOR40177523`):
  * Anl 5 (vor Teil 1): „Sofern ein gefährlicher Stoff unter Teil 1 dieser Anlage fällt und ebenfalls in Teil 2 angeführt ist, finden die in den Spalten 2 und 3 des Teils 2 genannten Mengenschwellen Anwendung.“
  * Anl 5 Anmerkung 3: „Gefährliche Stoffe, die in einem Betrieb nur in einer Menge von höchstens 2 % der relevanten Mengenschwelle vorhanden sind, bleiben bei der Berechnung der vorhandenen Gesamtmenge unberücksichtigt, wenn sie sich innerhalb eines Betriebs an einem Ort befinden, an dem sie nicht als Auslöser eines schweren Unfalls an einem anderen Ort des Betriebs wirken können.“
  * Anl 5 Anmerkung 6: „Bei gefährlichen Stoffen mit Eigenschaften, die zu mehr als einer Einstufung Anlass geben, gelten die jeweils niedrigsten Mengenschwellen.“
  * Anl 5 Anmerkung 21: „Wenn dieser gefährliche Stoff auch unter P5a entzündbare Flüssigkeiten oder P5b entzündbare Flüssigkeiten fällt, ist für die Beurteilung, welchen Bestimmungen des Abschnitts 8a der Betrieb unterliegt, die jeweils niedrigste Mengenschwelle heranzuziehen.“

Die Tabellen und die Additionsformel werden nicht wörtlich zitiert; die Werte stehen bei `teil1` und `teil2`.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage ‚GewO 1994 Anl5‘ (VwGH, nur Rechtssätze): 0 Treffer. Entscheidungstexte nicht durchsucht.

## Spannungen

**Wortlautfragen:**

* Die Einstufung eines Stoffs nach der CLP-Verordnung (EG) Nr. 1272/2008 und die Anmerkungen 8 bis 20 (etwa Ammoniumnitrat-Qualitäten, Toxizitätsäquivalenzfaktoren) werden nicht gerechnet; die Einstufung ist Eingabe.

## Befunde

* **Ein namentlich genannter Stoff hat die Schwellen aus Teil 2, nicht die seiner Kategorie (`teil2_geht_vor`).**
* **In der Additionsregel zählt ein Stoff je Gruppe mit der niedrigsten Schwelle dieser Gruppe (`schwellen_je_gruppe_der_addition`).**
* **Die Additionsregel wird je Gruppe (Gesundheit, physikalisch, Umwelt) getrennt angewandt; Teilmengen unter den Einzelschwellen können zusammen reichen (`addition_je_gruppe`).**

## Annahmen

* ‚Relevante Mengenschwelle‘ der 2-Prozent-Regel ist die Schwelle, die für die Klasse geprüft wird, als Eingabe.
* Die Additionsregel setzt voraus, dass kein einzelner Stoff seine Schwelle erreicht; das Modul prüft das nicht mit, weil dann ohnehin die Klasse gilt (§ 84b).

## Nicht modelliert

* Die Zusammensetzung der Stoffe, die Anmerkungen 1, 2, 5, 7 bis 20 und die Einstufungsfragen werden nur genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 5 GewO | `teil2_geht_vor`, `addition_je_gruppe`, `schwellen_je_gruppe_der_addition`, `niedrigste_schwelle`, `zwei_prozent`

namespace AustrianLawLean.GewO.GefaehrlicheStoffeAnlage5

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Unfallbetrieb84b (Mengenlage Klasse84)

/-- Beginn der gelesenen Fassung der Anlage 5. -/
def fassungAnlage5 : Datum := ⟨2015, 12, 29⟩

/-- Die Gefahrenkategorien des Teils 1. -/
inductive Kategorie where
  | h1 | h2 | h3 | p1a | p1b | p2 | p3a | p3b | p4 | p5a | p5b | p5c | p6a | p6b | p7 | p8 | e1 | e2 | o1 | o2 | o3
  deriving DecidableEq, Repr

/-- Die namentlich angeführten Stoffe des Teils 2. -/
inductive Stoff where
  | ammoniumnitratMischduenger | ammoniumnitratDuengemittel | ammoniumnitratTechnisch | ammoniumnitratOffSpec | kaliumnitratGeprillt | kaliumnitratKristallin
  | diarsenpentaoxid | diarsentrioxid | brom | chlor | nickelverbindungen | ethylenimin | fluor | formaldehyd | wasserstoff | chlorwasserstoff | bleialkyle | fluessiggasUndErdgas
  | acetylen | ethylenoxid | propylenoxid | methanol | mocaPulver | methylisocyanat | sauerstoff | toluylendiisocyanat | phosgen | arsin | phosphin | schwefeldichlorid | schwefeltrioxid
  | dioxineFurane | karzinogene | erdoelerzeugnisse | ammoniak | bortrifluorid | schwefelwasserstoff | piperidin | bisDimethylaminoethylMethylamin | ethylhexyloxypropylamin
  | natriumhypochloritGemisch | propylamin | tertButylacrylat | methylbutennitril | dazomet | methylacrylat | methylpyridin | bromchlorpropan
  deriving DecidableEq, Repr

/-- Die Schwellen der unteren und oberen Klasse in Kilogramm. -/
structure Schwellen where
  unten : Nat
  oben : Nat
  deriving DecidableEq, Repr

/-- **Anlage 5 Teil 1:** Schwellen je Gefahrenkategorie (kg). P3a und P3b gelten netto. -/
def teil1 : Kategorie → Schwellen
  | .h1 => ⟨5000, 20000⟩
  | .h2 | .h3 => ⟨50000, 200000⟩
  | .p1a => ⟨10000, 50000⟩
  | .p1b => ⟨50000, 200000⟩
  | .p2 => ⟨10000, 50000⟩
  | .p3a => ⟨150000, 500000⟩
  | .p3b => ⟨5000000, 50000000⟩
  | .p4 => ⟨50000, 200000⟩
  | .p5a => ⟨10000, 50000⟩
  | .p5b => ⟨50000, 200000⟩
  | .p5c => ⟨5000000, 50000000⟩
  | .p6a => ⟨10000, 50000⟩
  | .p6b => ⟨50000, 200000⟩
  | .p7 => ⟨50000, 200000⟩
  | .p8 => ⟨50000, 200000⟩
  | .e1 => ⟨100000, 200000⟩
  | .e2 => ⟨200000, 500000⟩
  | .o1 => ⟨100000, 500000⟩
  | .o2 => ⟨100000, 500000⟩
  | .o3 => ⟨50000, 200000⟩

/-- **Anlage 5 Teil 2:** Schwellen je namentlich angeführtem Stoff (kg). -/
def teil2 : Stoff → Schwellen
  | .ammoniumnitratMischduenger => ⟨5000000, 10000000⟩
  | .ammoniumnitratDuengemittel => ⟨1250000, 5000000⟩
  | .ammoniumnitratTechnisch => ⟨350000, 2500000⟩
  | .ammoniumnitratOffSpec => ⟨10000, 50000⟩
  | .kaliumnitratGeprillt => ⟨5000000, 10000000⟩
  | .kaliumnitratKristallin => ⟨1250000, 5000000⟩
  | .diarsenpentaoxid => ⟨1000, 2000⟩
  | .diarsentrioxid => ⟨100, 100⟩
  | .brom => ⟨20000, 100000⟩
  | .chlor => ⟨10000, 25000⟩
  | .nickelverbindungen => ⟨1000, 1000⟩
  | .ethylenimin => ⟨10000, 20000⟩
  | .fluor => ⟨10000, 20000⟩
  | .formaldehyd => ⟨5000, 50000⟩
  | .wasserstoff => ⟨5000, 50000⟩
  | .chlorwasserstoff => ⟨25000, 250000⟩
  | .bleialkyle => ⟨5000, 50000⟩
  | .fluessiggasUndErdgas => ⟨50000, 200000⟩
  | .acetylen => ⟨5000, 50000⟩
  | .ethylenoxid => ⟨5000, 50000⟩
  | .propylenoxid => ⟨5000, 50000⟩
  | .methanol => ⟨500000, 5000000⟩
  | .mocaPulver => ⟨10, 10⟩
  | .methylisocyanat => ⟨150, 150⟩
  | .sauerstoff => ⟨200000, 2000000⟩
  | .toluylendiisocyanat => ⟨10000, 100000⟩
  | .phosgen => ⟨300, 750⟩
  | .arsin => ⟨200, 1000⟩
  | .phosphin => ⟨200, 1000⟩
  | .schwefeldichlorid => ⟨1000, 1000⟩
  | .schwefeltrioxid => ⟨15000, 75000⟩
  | .dioxineFurane => ⟨1, 1⟩
  | .karzinogene => ⟨500, 2000⟩
  | .erdoelerzeugnisse => ⟨2500000, 25000000⟩
  | .ammoniak => ⟨50000, 200000⟩
  | .bortrifluorid => ⟨5000, 20000⟩
  | .schwefelwasserstoff => ⟨5000, 20000⟩
  | .piperidin => ⟨50000, 200000⟩
  | .bisDimethylaminoethylMethylamin => ⟨50000, 200000⟩
  | .ethylhexyloxypropylamin => ⟨50000, 200000⟩
  | .natriumhypochloritGemisch => ⟨200000, 500000⟩
  | .propylamin => ⟨500000, 2000000⟩
  | .tertButylacrylat => ⟨200000, 500000⟩
  | .methylbutennitril => ⟨500000, 2000000⟩
  | .dazomet => ⟨100000, 200000⟩
  | .methylacrylat => ⟨500000, 2000000⟩
  | .methylpyridin => ⟨500000, 2000000⟩
  | .bromchlorpropan => ⟨500000, 2000000⟩

/-- Die Stoffe der Anmerkung 21 (Teil 2 Z 42 bis 48). -/
def anmerkung21 : Stoff → Bool
  | .propylamin | .tertButylacrylat | .methylbutennitril | .dazomet | .methylacrylat | .methylpyridin | .bromchlorpropan => true
  | _ => false

/-- Die jeweils niedrigere Schwelle je Klasse. -/
def niedriger (a b : Schwellen) : Schwellen := ⟨min a.unten b.unten, min a.oben b.oben⟩

/-- Niedrigste Schwellen über mehrere Kategorien; ohne Kategorie keine. -/
def niedrigsteDerKategorien : List Kategorie → Option Schwellen
  | [] => none
  | k :: ks => some (ks.foldl (fun s k' => niedriger s (teil1 k')) (teil1 k))

/-- **Anlage 5 (vor Teil 1), Anmerkungen 6 und 21:** Ist der Stoff in Teil 2 genannt, gelten dessen Schwellen (bei den Stoffen der Anmerkung 21 die niedrigere gegenüber P5a und P5b), sonst die niedrigste seiner
    Kategorien. Fällt der Stoff unter keine Regel, gibt es keine Schwelle. -/
def schwellen (tag : Datum) (stoff : Option Stoff) (kategorien : List Kategorie) : Option (Option Schwellen) :=
  seit fassungAnlage5 tag (match stoff with
    | some s => some (if anmerkung21 s then
        (kategorien.filter (fun k => k == .p5a || k == .p5b)).foldl (fun acc k => niedriger acc (teil1 k)) (teil2 s)
      else teil2 s)
    | none => niedrigsteDerKategorien kategorien)

/-- **Anlage 5 Anmerkung 3:** Eine Menge von höchstens 2 % der relevanten Schwelle bleibt unberücksichtigt, wenn sie an einem Ort liegt, an dem sie keinen schweren Unfall anderswo auslösen kann. -/
def zaehltMit (tag : Datum) (mengeKg schwelleKg : Nat) (kannAnderswoNichtAusloesen : Bool) : Option Bool :=
  seit fassungAnlage5 tag (!(decide (50 * mengeKg ≤ schwelleKg) && kannAnderswoNichtAusloesen))

/-- Erreicht die Summe der Quotienten q/Q den Wert 1? Exakt: q · (P / Q) summiert gegen das Produkt P aller Schwellen. Jedes Paar ist (Menge, Schwelle > 0). -/
def summeErreichtEins (paare : List (Nat × Nat)) : Bool :=
  let p := paare.foldl (fun a x => a * x.2) 1
  decide (p ≤ paare.foldl (fun a x => a + x.1 * (p / x.2)) 0)

/-- Die drei Gruppen der Additionsregel (Anmerkung 4 lit a bis c). -/
inductive Gruppe where
  | gesundheit
  | physikalisch
  | umwelt
  deriving DecidableEq, Repr

/-- Welche Kategorien in welcher Gruppe addiert werden. -/
def gruppeDer : Kategorie → Option Gruppe
  | .h1 | .h2 | .h3 => some .gesundheit
  | .p1a | .p1b | .p2 | .p3a | .p3b | .p4 | .p5a | .p5b | .p5c | .p6a | .p6b | .p7 | .p8 => some .physikalisch
  | .e1 | .e2 => some .umwelt
  | .o1 | .o2 | .o3 => none

/-- Ein Posten der Addition: Menge und die für ihn geltende Schwelle in dieser Gruppe (kg). -/
structure Posten where
  gruppe : Gruppe
  mengeKg : Nat
  schwellen : Schwellen

/-- **Anlage 5 Anmerkung 4 lit a bis c:** Eine der drei Gruppensummen (q/QL bzw. q/QU) ist mindestens 1. -/
def additionErreicht (posten : List Posten) (welcheSchwelle : Schwellen → Nat) : Bool :=
  [Gruppe.gesundheit, .physikalisch, .umwelt].any (fun g =>
    summeErreichtEins ((posten.filter (fun p => p.gruppe == g)).map (fun p => (p.mengeKg, welcheSchwelle p.schwellen))))

/-- Die Schwellen eines Stoffs in einer Gruppe der Additionsregel; `none`, wenn keine seiner Einstufungen in die Gruppe fällt. -/
def schwellenDerGruppe (stoff : Option Stoff) (kategorien : List Kategorie) (g : Gruppe) : Option Schwellen :=
  let ks := kategorien.filter (fun k => gruppeDer k == some g)
  if ks.isEmpty then none else match stoff with
    | some s => some (if anmerkung21 s then (ks.filter (fun k => k == .p5a || k == .p5b)).foldl (fun acc k => niedriger acc (teil1 k)) (teil2 s) else teil2 s)
    | none => niedrigsteDerKategorien ks

/-- **Anlage 5 Anmerkung 6 Satz 2:** Für die Additionsregel zählt ein Stoff in jeder Gruppe, unter die eine seiner Einstufungen fällt, mit der niedrigsten Mengenschwelle dieser Gruppe (lit a, b, c), nicht mit der niedrigsten
    über alle Einstufungen. Ein namentlich genannter Stoff behält die Schwellen aus Teil 2 (bei den Stoffen der Anmerkung 21 in der Gruppe der physikalischen Gefahren die niedrigere gegenüber P5a und P5b). Die
    Einstufung ist Eingabe. -/
def postenDesStoffs (tag : Datum) (mengeKg : Nat) (stoff : Option Stoff) (kategorien : List Kategorie) : Option (List Posten) :=
  seit fassungAnlage5 tag ([Gruppe.gesundheit, .physikalisch, .umwelt].filterMap (fun g =>
    (schwellenDerGruppe stoff kategorien g).map (fun s => ⟨g, mengeKg, s⟩)))

/-- **§ 84b mit Anlage 5:** die Mengenlage eines Betriebs für einen maßgeblichen Stoff, mit den Ergebnissen der Additionsregel. -/
def mengenlage (tag : Datum) (mengeKg : Nat) (s : Schwellen) (posten : List Posten) : Option Mengenlage :=
  seit fassungAnlage5 tag ⟨mengeKg, s.unten, s.oben, additionErreicht posten (·.unten), additionErreicht posten (·.oben)⟩

/-! ## Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- Teil 2 geht Teil 1 vor: Chlor hat eigene, niedrigere oder höhere Werte, auch wenn es giftig ist. -/
theorem teil2_geht_vor :
    schwellen heute (some .chlor) [.h2, .e1] = some (some ⟨10000, 25000⟩) ∧
    schwellen heute (some .fluessiggasUndErdgas) [.p2] = some (some ⟨50000, 200000⟩) ∧
    schwellen heute (some .methanol) [.p5a] = some (some ⟨500000, 5000000⟩) ∧
    schwellen heute (some .propylamin) [.p5a] = some (some ⟨10000, 50000⟩) ∧
    schwellen heute (some .propylamin) [] = some (some ⟨500000, 2000000⟩) ∧
    schwellen heute none [] = some none ∧
    schwellen ⟨2015, 12, 28⟩ (some .chlor) [] = none := by decide

/-- Bei mehreren Kategorien gilt die niedrigste Schwelle je Klasse. -/
theorem niedrigste_schwelle :
    schwellen heute none [.p2, .h1] = some (some ⟨5000, 20000⟩) ∧ schwellen heute none [.p8, .e1] = some (some ⟨50000, 200000⟩) ∧
    schwellen heute none [.e1, .p8] = some (some ⟨50000, 200000⟩) := by decide

/-- Zwei Teilmengen unter den Einzelschwellen erreichen zusammen die untere Klasse; Gruppen werden nicht vermischt; genau 1 reicht. -/
theorem addition_je_gruppe :
    summeErreichtEins [(5000, 10000), (25000, 50000)] = true ∧ summeErreichtEins [(4999, 10000), (25000, 50000)] = false ∧
    summeErreichtEins [] = false ∧
    additionErreicht [⟨.gesundheit, 3000, ⟨5000, 20000⟩⟩, ⟨.gesundheit, 20000, ⟨50000, 200000⟩⟩] (·.unten) = true ∧
    additionErreicht [⟨.gesundheit, 3000, ⟨5000, 20000⟩⟩, ⟨.umwelt, 20000, ⟨50000, 200000⟩⟩] (·.unten) = false ∧
    (mengenlage heute 3000 ⟨5000, 20000⟩ [⟨.physikalisch, 6000, ⟨10000, 50000⟩⟩, ⟨.physikalisch, 25000, ⟨50000, 200000⟩⟩]).map
      (AustrianLawLean.GewO.Unfallbetrieb84b.klasse heute) = some (some .untere) := by decide

/-- Die 2-Prozent-Regel greift nur bis genau 2 % und nur an ungefährlichem Ort. -/
theorem zwei_prozent :
    zaehltMit heute 200 10000 true = some false ∧ zaehltMit heute 201 10000 true = some true ∧ zaehltMit heute 200 10000 false = some true := by decide

/-- Die Additionsregel nimmt je Gruppe die niedrigste Schwelle der Gruppe, nicht die niedrigste insgesamt: H2 zählt bei der Gesundheit mit 50 t, P2 bei den physikalischen Gefahren mit 10 t, E1 bei der Umwelt mit 100 t. -/
theorem schwellen_je_gruppe_der_addition :
    (postenDesStoffs heute 40000 none [.h2, .p2, .e1]).map (·.map (fun p => (p.gruppe, p.schwellen))) =
      some [(.gesundheit, ⟨50000, 200000⟩), (.physikalisch, ⟨10000, 50000⟩), (.umwelt, ⟨100000, 200000⟩)] ∧
    (postenDesStoffs heute 40000 none [.h2, .p2]).map (additionErreicht · (·.unten)) = some true ∧
    (postenDesStoffs heute 9000 none [.h2, .p2]).map (additionErreicht · (·.unten)) = some false ∧
    (postenDesStoffs heute 1000 (some .propylamin) [.p5a]).map (·.map (·.schwellen)) = some [⟨10000, 50000⟩] ∧
    (postenDesStoffs heute 1000 (some .propylamin) [.h2]).map (·.map (·.schwellen)) = some [⟨500000, 2000000⟩] ∧
    (postenDesStoffs heute 1000 none [.o1]).map List.length = some 0 ∧
    (postenDesStoffs ⟨2015, 12, 28⟩ 1000 none [.p2]).isSome = false := by decide

/-! ## Grenzen und Einzelfälle -/

/-- Anlage 5 Teil 1, abgeschrieben aus der Tabelle des RIS. -/
theorem teil1_tabelle :
    teil1 .h1 = ⟨5000, 20000⟩ ∧
    teil1 .h2 = ⟨50000, 200000⟩ ∧
    teil1 .h3 = ⟨50000, 200000⟩ ∧
    teil1 .p1a = ⟨10000, 50000⟩ ∧
    teil1 .p1b = ⟨50000, 200000⟩ ∧
    teil1 .p2 = ⟨10000, 50000⟩ ∧
    teil1 .p3a = ⟨150000, 500000⟩ ∧
    teil1 .p3b = ⟨5000000, 50000000⟩ ∧
    teil1 .p4 = ⟨50000, 200000⟩ ∧
    teil1 .p5a = ⟨10000, 50000⟩ ∧
    teil1 .p5b = ⟨50000, 200000⟩ ∧
    teil1 .p5c = ⟨5000000, 50000000⟩ ∧
    teil1 .p6a = ⟨10000, 50000⟩ ∧
    teil1 .p6b = ⟨50000, 200000⟩ ∧
    teil1 .p7 = ⟨50000, 200000⟩ ∧
    teil1 .p8 = ⟨50000, 200000⟩ ∧
    teil1 .e1 = ⟨100000, 200000⟩ ∧
    teil1 .e2 = ⟨200000, 500000⟩ ∧
    teil1 .o1 = ⟨100000, 500000⟩ ∧
    teil1 .o2 = ⟨100000, 500000⟩ ∧
    teil1 .o3 = ⟨50000, 200000⟩ := by decide

/-- Anlage 5 Teil 2, Z 1 bis 12. -/
theorem teil2_tabelle_1 :
    teil2 .ammoniumnitratMischduenger = ⟨5000000, 10000000⟩ ∧
    teil2 .ammoniumnitratDuengemittel = ⟨1250000, 5000000⟩ ∧
    teil2 .ammoniumnitratTechnisch = ⟨350000, 2500000⟩ ∧
    teil2 .ammoniumnitratOffSpec = ⟨10000, 50000⟩ ∧
    teil2 .kaliumnitratGeprillt = ⟨5000000, 10000000⟩ ∧
    teil2 .kaliumnitratKristallin = ⟨1250000, 5000000⟩ ∧
    teil2 .diarsenpentaoxid = ⟨1000, 2000⟩ ∧
    teil2 .diarsentrioxid = ⟨100, 100⟩ ∧
    teil2 .brom = ⟨20000, 100000⟩ ∧
    teil2 .chlor = ⟨10000, 25000⟩ ∧
    teil2 .nickelverbindungen = ⟨1000, 1000⟩ ∧
    teil2 .ethylenimin = ⟨10000, 20000⟩ := by decide

/-- Anlage 5 Teil 2, Z 13 bis 24. -/
theorem teil2_tabelle_2 :
    teil2 .fluor = ⟨10000, 20000⟩ ∧
    teil2 .formaldehyd = ⟨5000, 50000⟩ ∧
    teil2 .wasserstoff = ⟨5000, 50000⟩ ∧
    teil2 .chlorwasserstoff = ⟨25000, 250000⟩ ∧
    teil2 .bleialkyle = ⟨5000, 50000⟩ ∧
    teil2 .fluessiggasUndErdgas = ⟨50000, 200000⟩ ∧
    teil2 .acetylen = ⟨5000, 50000⟩ ∧
    teil2 .ethylenoxid = ⟨5000, 50000⟩ ∧
    teil2 .propylenoxid = ⟨5000, 50000⟩ ∧
    teil2 .methanol = ⟨500000, 5000000⟩ ∧
    teil2 .mocaPulver = ⟨10, 10⟩ ∧
    teil2 .methylisocyanat = ⟨150, 150⟩ := by decide

/-- Anlage 5 Teil 2, Z 25 bis 36. -/
theorem teil2_tabelle_3 :
    teil2 .sauerstoff = ⟨200000, 2000000⟩ ∧
    teil2 .toluylendiisocyanat = ⟨10000, 100000⟩ ∧
    teil2 .phosgen = ⟨300, 750⟩ ∧
    teil2 .arsin = ⟨200, 1000⟩ ∧
    teil2 .phosphin = ⟨200, 1000⟩ ∧
    teil2 .schwefeldichlorid = ⟨1000, 1000⟩ ∧
    teil2 .schwefeltrioxid = ⟨15000, 75000⟩ ∧
    teil2 .dioxineFurane = ⟨1, 1⟩ ∧
    teil2 .karzinogene = ⟨500, 2000⟩ ∧
    teil2 .erdoelerzeugnisse = ⟨2500000, 25000000⟩ ∧
    teil2 .ammoniak = ⟨50000, 200000⟩ ∧
    teil2 .bortrifluorid = ⟨5000, 20000⟩ := by decide

/-- Anlage 5 Teil 2, Z 37 bis 48. -/
theorem teil2_tabelle_4 :
    teil2 .schwefelwasserstoff = ⟨5000, 20000⟩ ∧
    teil2 .piperidin = ⟨50000, 200000⟩ ∧
    teil2 .bisDimethylaminoethylMethylamin = ⟨50000, 200000⟩ ∧
    teil2 .ethylhexyloxypropylamin = ⟨50000, 200000⟩ ∧
    teil2 .natriumhypochloritGemisch = ⟨200000, 500000⟩ ∧
    teil2 .propylamin = ⟨500000, 2000000⟩ ∧
    teil2 .tertButylacrylat = ⟨200000, 500000⟩ ∧
    teil2 .methylbutennitril = ⟨500000, 2000000⟩ ∧
    teil2 .dazomet = ⟨100000, 200000⟩ ∧
    teil2 .methylacrylat = ⟨500000, 2000000⟩ ∧
    teil2 .methylpyridin = ⟨500000, 2000000⟩ ∧
    teil2 .bromchlorpropan = ⟨500000, 2000000⟩ := by decide

/-- Anmerkung 4 lit a bis c. -/
theorem gruppen_der_addition :
    gruppeDer .h1 = some .gesundheit ∧
    gruppeDer .h2 = some .gesundheit ∧
    gruppeDer .h3 = some .gesundheit ∧
    gruppeDer .p1a = some .physikalisch ∧
    gruppeDer .p1b = some .physikalisch ∧
    gruppeDer .p2 = some .physikalisch ∧
    gruppeDer .p3a = some .physikalisch ∧
    gruppeDer .p3b = some .physikalisch ∧
    gruppeDer .p4 = some .physikalisch ∧
    gruppeDer .p5a = some .physikalisch ∧
    gruppeDer .p5b = some .physikalisch ∧
    gruppeDer .p5c = some .physikalisch ∧
    gruppeDer .p6a = some .physikalisch ∧
    gruppeDer .p6b = some .physikalisch ∧
    gruppeDer .p7 = some .physikalisch ∧
    gruppeDer .p8 = some .physikalisch ∧
    gruppeDer .e1 = some .umwelt ∧
    gruppeDer .e2 = some .umwelt ∧
    gruppeDer .o1 = none ∧
    gruppeDer .o2 = none ∧
    gruppeDer .o3 = none := by decide

/-- Die Umweltgruppe zählt mit; die niedrigere Schwelle holt Anmerkung 21 nur aus P5a und P5b. -/
theorem addition_und_anmerkung21 :
    (schwellen ⟨2015, 12, 29⟩ (some .chlor) []).isSome = true ∧
    (schwellen ⟨2015, 12, 28⟩ (some .chlor) []).isSome = false ∧
    additionErreicht [⟨.umwelt, 100000, ⟨100000, 200000⟩⟩] (·.unten) = true ∧
    additionErreicht [⟨.umwelt, 99999, ⟨100000, 200000⟩⟩] (·.unten) = false ∧
    schwellen ⟨2026, 12, 25⟩ (some .propylamin) [.h1] = some (some ⟨500000, 2000000⟩) ∧
    schwellen ⟨2026, 12, 25⟩ (some .propylamin) [.p5a] = some (some ⟨10000, 50000⟩) := by decide

end AustrianLawLean.GewO.GefaehrlicheStoffeAnlage5
