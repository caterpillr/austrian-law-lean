import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Garagengesetz 2008: Lagerung brennbarer Flüssigkeiten und Zapfstellen (§§ 30 bis 38 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026: § 30 `LWI40001300`, § 31 `LWI40001301`, § 32 `LWI40001302`,
§ 33 `LWI40001303`, § 34 `LWI40001304`, § 35 `LWI40001305`, § 36 `LWI40001306`, § 37 `LWI40001307`, § 38 `LWI40001308`
(Fassungsbeginn im RIS 1. Jänner 2014). Stammfassung LGBl. für Wien Nr. 34/2009.

Zitate:
* **§ 30 Abs 2:** „Die in Tankstellen gelagerten brennbaren Flüssigkeiten der Gefahrenklassen I und II dürfen nur in unterirdischen Lagerbehältern oder in Behältern von Kleinzapfgeräten gelagert werden.“
* **§ 31 Abs 2:** „Unterirdische Lagerbehälter haben einen Mindestabstand von 1 m zu Gebäuden, Fundamenten und ähnlichen Bauteilen, Kanälen und Nachbargrenzen aufzuweisen.“
* **§ 32:** „Innerhalb von Gebäuden dürfen brennbare Flüssigkeiten der Gefahrenklasse III höchstens in einer Menge von 100.000 Liter und nur in Lagerbehältern, die in Lagerräumen für brennbare Flüssigkeiten aufgestellt sind, gelagert werden.“
* **§ 33 Abs 2:** „Zu Nachbargrenzen hat der einzuhaltende Mindestabstand im Fall des Abs. 1 Z 1 12 m, im Fall des Abs. 1 Z 2 und 3 25 m zu betragen.“
* **§ 34 Abs 4:** „Der Mindestquerschnitt der Lüftungsöffnungen hat 300 cm2 zu betragen.“
* **§ 34 Abs 8 Z 3:** „bei ortsveränderlichen Behältern (Fässern, Kanistern und dgl.) der Hälfte der gesamten höchstzulässigen Lagermenge, mindestens jedoch der Lagermenge des größten Behälters zu entsprechen.“
* **§ 36 Abs 6:** „Die Mündungen müssen von Öffnungen von Abgasanlagen, Öffnungen in Regenfallrohren und öffenbaren Fenstern einen horizontalen Abstand von mindestens 2 m haben.“
* **§ 38 Abs 1:** „Zapfsäulen zur Abgabe brennbarer Flüssigkeiten der Gefahrenklassen I und II müssen von Gebäuden mindestens 5 m und von oberirdischen Lagerbehältern mindestens 8 m entfernt sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit `stichtag` geben vor dem 1. Jänner 2014 (Beginn der Fassungen im RIS) `none`. Bestehende Tankstellen: § 62
Abs 5 lässt alte Bewilligungen unberührt, Abs 6 verlangt für einwandige unterirdische Behälter und Rohrleitungen die Nachrüstung
binnen fünf Jahren ab Inkrafttreten; das Inkrafttreten der Stammfassung LGBl. Nr. 34/2009 ist nicht gelesen, § 62 Abs 6 ist
nicht modelliert. Die Funktionen beantworten also nur Anforderungen an eine Anlage nach geltendem Recht, nicht den Bestandsschutz.

**Anwendungsbereich:** Das Gesetz erfasst Anlagen zum Einstellen von Kraftfahrzeugen, kraftbetriebene Parkeinrichtungen
und Tankstellen (§ 1). Die §§ 30 bis 38 betreffen die Lagerung bei Tankstellen; für andere Lagerungen (etwa im Keller eines
Wohnhauses) sagen die Funktionen nichts.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt beim VwGH und beim LVwG Wien mit der Norm `"GaragenG Wr 2008"`; zu §§ 30 bis 38 nennt nur eine Entscheidung des LVwG
Wien (VGW-111/082/12227/2015/E, `ECLI:AT:LVWGWI:2016:VGW.111.082.12227.2015.E`) den § 36 Abs 2, dort in einem Zitat eines
Bebauungsplans; kein Rechtssatz zu den hier modellierten Abständen. Die Entscheidungstexte sind sonst nicht durchsucht.

## Befunde

* **Zur Nachbargrenze ist nie weniger Abstand verlangt als zur öffnungslosen Brandwand (`nachbar_nicht_kleiner`):** Von 300 bis
  100.000 Liter sind es 1 m zur Wand und 12 m zur Grenze.
* **Über 200.000 Liter darf manches näher als 25 m stehen:** Die Schutzzone verbietet nur brennbare Lagerungen und bestimmte
  Gebäude (`schutzzone_beispiele`); zur öffnungslosen Brandwand bleiben die 5 m der Z 2.
* **Die Mindestabstände wachsen mit der Menge (`abstand_monoton`):** Wo § 33 bei beiden Mengen einen Abstand zum selben
  Gegenüber nennt, ist er bei der größeren Menge nicht kleiner. Zu sonstigen Wänden nennt er über 100.000 Liter keinen mehr
  (`sonstige_wand_ueber_hunderttausend`).
* **Bei ortsveränderlichen Behältern reicht die Hälfte nicht, wenn ein Behälter mehr fasst (`wanne_fass_mindestens_groesster`):**
  Die Wanne muss immer auch den größten Behälter fassen.

## Nicht modelliert

* § 31 Abs 1: Ausführung (doppelwandig, Leckanzeige, Beschichtung): Stand der Technik.
* § 31 Abs 4: Bemessung von Überdeckungen und Domschächten: statische Anforderungen ohne Zahl.
* § 34 Abs 1, 6, 7, 10 (Zugang, Beleuchtung, unzulässige Einbauten, Aufschriften), § 35 Abs 1 und 4, § 36 Abs 1 bis 5 und 8 bis 11,
  § 37 Abs 1 und 3 bis 6, § 38 Abs 4 und 8: Werkstoffe, Bauweise und Zweckbegriffe ohne eigene Zahl.
* § 33 Abs 3 und 4 (Gefährdungsfreiheit, Eignung von Kunststoffbehältern) und § 38 Abs 6 Satz 2 (Neigung der Verkehrsflächen).
-/
-- Modultabelle: §§ 30 bis 38 Wiener Garagengesetz 2008 | `abstand_monoton`, `nachbar_nicht_kleiner`, `wanne_fass_mindestens_groesster`

namespace AustrianLawLean.WrGarG.Lagerung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassungen im RIS. -/
def abRis (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2014, 1, 1⟩

/-! ## §§ 30 und 32: Wo gelagert werden darf -/

/-- Gefahrenklasse der brennbaren Flüssigkeit. -/
inductive Klasse where
  | eins
  | zwei
  | drei
  deriving DecidableEq, Repr

/-- Art des Lagerbehälters. -/
inductive Behaelter where
  | unterirdisch
  | kleinzapfgeraet
  | oberirdisch
  deriving DecidableEq, Repr

/-- § 30 Abs 2: In Tankstellen sind Flüssigkeiten der Klassen I und II nur unterirdisch oder in Behältern von Kleinzapfgeräten
zulässig; für Klasse III sagt Abs 2 nichts (`none`). `true` heißt nur: Abs 2 schließt den Behälter nicht aus. -/
def tankstellenBehaelterNichtAusgeschlossen (k : Klasse) (b : Behaelter) : Option Bool :=
  match k with
  | .drei => none
  | _ => some (b == .unterirdisch || b == .kleinzapfgeraet)

/-- § 30 Abs 3: In einem unterteilten Behälter dürfen Kraftstoffe der Klassen I oder II und ausschließlich Heizzwecken
dienende Flüssigkeit der Klasse III nicht in benachbarten Kammern liegen. `true` heißt nur: Das Verbot greift nicht. -/
def kammernNichtVerboten (benachbartMitKraftstoffIoderIIUndHeizoel : Bool) : Bool := !benachbartMitKraftstoffIoderIIUndHeizoel

/-- Wo und wie die Flüssigkeit der Klasse III im Gebäude steht. -/
structure Innenlagerung where
  /-- Gesamtmenge in Litern. -/
  mengeL : Nat
  /-- Die Behälter stehen in Lagerräumen für brennbare Flüssigkeiten. -/
  imLagerraum : Bool
  /-- Ortsveränderliche Behälter (Fässer, Kanister). -/
  ortsveraenderlich : Bool
  /-- Inhalt des größten ortsveränderlichen Behälters in Litern. -/
  groessterInhaltL : Nat
  /-- Der Behälter steht in einer Auffangwanne oder ist doppelwandig mit Leckanzeigesystem. -/
  wanneOderDoppelwandig : Bool
  deriving DecidableEq, Repr

/-- § 32: Im Gebäude höchstens 100.000 Liter und nur in Lagerräumen; ausgenommen sind bis 60 Liter in ortsveränderlichen
Behältern von höchstens 20 Litern (Z 1) und bis 500 Liter in Lagerbehältern mit Auffangwanne oder doppelwandig mit Leckanzeige
(Z 2). Ob ein ortsveränderlicher Behälter ein ‚Lagerbehälter‘ der Z 2 ist, sagt der Text nicht (`offen`). Lesart: Die Ausnahmen
heben Satz 1 ganz auf; ‚Gesamtmenge‘ meint die Menge der jeweiligen Lagerung. `ja` heißt nur: § 32 schließt die Lagerung nicht
aus. -/
def innenNichtAusgeschlossen (l : Innenlagerung) : Wertung :=
  if (l.imLagerraum && decide (l.mengeL ≤ 100000)) ||
      (l.ortsveraenderlich && decide (l.mengeL ≤ 60) && decide (l.groessterInhaltL ≤ 20)) ||
      (!l.ortsveraenderlich && l.wanneOderDoppelwandig && decide (l.mengeL ≤ 500)) then .ja
  else if l.ortsveraenderlich && l.wanneOderDoppelwandig && decide (l.mengeL ≤ 500) then .offen
  else .nein

theorem innen_grenzen :
    innenNichtAusgeschlossen ⟨60, false, true, 20, false⟩ = .ja ∧ innenNichtAusgeschlossen ⟨61, false, true, 20, false⟩ = .nein ∧
    innenNichtAusgeschlossen ⟨60, false, true, 21, false⟩ = .nein ∧ innenNichtAusgeschlossen ⟨500, false, false, 0, true⟩ = .ja ∧
    innenNichtAusgeschlossen ⟨501, false, false, 0, true⟩ = .nein ∧ innenNichtAusgeschlossen ⟨400, false, true, 200, true⟩ = .offen ∧
    innenNichtAusgeschlossen ⟨100000, true, false, 0, false⟩ = .ja ∧ innenNichtAusgeschlossen ⟨100001, true, false, 0, false⟩ = .nein := by decide

theorem tankstellen_behaelter :
    tankstellenBehaelterNichtAusgeschlossen .eins .oberirdisch = some false ∧ tankstellenBehaelterNichtAusgeschlossen .zwei .kleinzapfgeraet = some true ∧
    tankstellenBehaelterNichtAusgeschlossen .drei .oberirdisch = none ∧ kammernNichtVerboten true = false := by decide

/-! ## § 31: Unterirdische Lagerbehälter -/

/-- § 31 Abs 2 und 3: mindestens 1 m zu Gebäuden, Fundamenten, Kanälen und Nachbargrenzen, mindestens 50 cm zwischen
Behältern, nicht unter Bauwerken. Abstände in cm; ohne zweiten Behälter `zweiterCm = none`. `true` heißt nur: diese Regeln sind
eingehalten, nicht dass der Behälter zulässig ist (§ 31 Abs 1 und 4 sind nicht geprüft). -/
def unterirdischAbstaendeErfuellt (zuBauwerkenCm : Nat) (zweiterCm : Option Nat) (unterBauwerk : Bool) : Bool :=
  decide (100 ≤ zuBauwerkenCm) && (match zweiterCm with | some a => decide (50 ≤ a) | none => true) && !unterBauwerk

theorem unterirdisch_grenzen :
    unterirdischAbstaendeErfuellt 100 (some 50) false = true ∧ unterirdischAbstaendeErfuellt 99 none false = false ∧
    unterirdischAbstaendeErfuellt 100 (some 49) false = false ∧ unterirdischAbstaendeErfuellt 100 none true = false := by decide

/-! ## § 33: Oberirdische Lagerung der Klasse III im Freien -/

/-- Stufe des § 33 Abs 1 nach der Menge: unter 300 Litern (keine Abstandsregel), Z 1, Z 2, Z 3. -/
inductive Stufe where
  | unter300
  | z1
  | z2
  | z3
  deriving DecidableEq, Repr

/-- § 33 Abs 1: Z 1 von 300 bis 100.000 Liter, Z 2 über 100.000 bis 200.000, Z 3 über 200.000. -/
def stufe (mengeL : Nat) : Stufe :=
  if mengeL < 300 then .unter300
  else if mengeL ≤ 100000 then .z1
  else if mengeL ≤ 200000 then .z2
  else .z3

/-- Wogegen der Abstand gemessen wird. -/
inductive Gegenueber where
  /-- Öffnungslose brandabschnittsbildende Wand aus Baustoffen mindestens A2 (lit a). -/
  | oeffnungsloseBrandwand
  /-- Öffnung in einer solchen Wand (lit b). -/
  | oeffnungInBrandwand
  /-- Sonstige Wand (Z 1 lit c); Z 2 und 3 nennen für sie keinen Abstand. -/
  | sonstigeWand
  /-- Wand eines Gebäudes in nicht brandabschnittsbildender Ausführung oder brennbare Lagerung (Z 2 lit c; bei Z 1 unter lit c). -/
  | gebaeudewandNichtBrandabschnittOderLagerung
  /-- Nachbargrenze (Abs 2). -/
  | nachbargrenze
  deriving DecidableEq, Repr

/-- Rang der Mengenstufe. -/
def stufenRang : Stufe → Nat
  | .unter300 => 0
  | .z1 => 1
  | .z2 => 2
  | .z3 => 3

/-- Die Tabelle des § 33 Abs 1 und 2 nach Mengenstufe. -/
def abstandStufe (s : Stufe) (g : Gegenueber) : Option Nat :=
  match s, g with
  | .unter300, _ => none
  | .z1, .oeffnungsloseBrandwand => some 100
  | .z1, .oeffnungInBrandwand => some 500
  | .z1, .sonstigeWand => some 1200
  | .z1, .gebaeudewandNichtBrandabschnittOderLagerung => some 1200
  | .z1, .nachbargrenze => some 1200
  | .z2, .oeffnungsloseBrandwand => some 500
  | .z2, .oeffnungInBrandwand => some 1000
  | .z2, .sonstigeWand => none
  | .z2, .gebaeudewandNichtBrandabschnittOderLagerung => some 2500
  | .z2, .nachbargrenze => some 2500
  | .z3, .oeffnungsloseBrandwand => some 500
  | .z3, .oeffnungInBrandwand => some 1000
  | .z3, .sonstigeWand => none
  | .z3, .gebaeudewandNichtBrandabschnittOderLagerung => none
  | .z3, .nachbargrenze => some 2500

/-- § 33 Abs 1 und 2: Mindestabstand in cm; `none`, wo § 33 keinen Abstand nennt (unter 300 Litern; sonstige Wände über 100.000
Liter). Bei Z 3 gelten nach Satz 3 nur die Abstände der Z 2 lit a und b; die Wände und Lagerungen der lit c erfasst dort die
allseitige Schutzzone von 25 m (`schutzzoneEingehalten`), für die diese Funktion `none` gibt. -/
def mindestAbstandCm (mengeL : Nat) (g : Gegenueber) : Option Nat := abstandStufe (stufe mengeL) g

/-- § 33 Abs 1 Z 3 Satz 2: In der Schutzzone von 25 m keine brennbaren Gegenstände und Stoffe und keine Gebäude mit
Aufenthaltsräumen, zur Lagerung brennbarer Stoffe oder mit nicht brandabschnittsbildenden Außenwänden. `true`: Das Objekt
im Abstand `abstandCm` ist mit der Schutzzone vereinbar. -/
def schutzzoneEingehalten (brennbar aufenthaltsraeume lagerGebaeude nichtBrandabschnitt : Bool) (abstandCm : Nat) : Bool :=
  decide (2500 ≤ abstandCm) || !(brennbar || aufenthaltsraeume || lagerGebaeude || nichtBrandabschnitt)

theorem schutzzone_beispiele :
    schutzzoneEingehalten false false false false 500 = true ∧ schutzzoneEingehalten false true false false 2499 = false ∧
    schutzzoneEingehalten false true false false 2500 = true ∧ schutzzoneEingehalten true false false false 2499 = false := by
  decide

theorem garagen_stufe_grenzen :
    stufe 299 = .unter300 ∧ stufe 300 = .z1 ∧ stufe 100000 = .z1 ∧ stufe 100001 = .z2 ∧ stufe 200000 = .z2 ∧
    stufe 200001 = .z3 ∧ mindestAbstandCm 299 .nachbargrenze = none ∧
    mindestAbstandCm 200001 .oeffnungsloseBrandwand = some 500 := by decide

/-- Zur Nachbargrenze ist nie weniger verlangt als zur öffnungslosen Brandwand. -/
theorem nachbar_nicht_kleiner (m : Nat) :
    (mindestAbstandCm m .oeffnungsloseBrandwand).getD 0 ≤ (mindestAbstandCm m .nachbargrenze).getD 0 := by
  unfold mindestAbstandCm; cases stufe m <;> decide

/-- Nennt § 33 bei beiden Mengen einen Abstand zum selben Gegenüber, ist er bei der größeren Menge nicht kleiner. -/
theorem abstand_monoton (g : Gegenueber) {a b x y : Nat} (h : a ≤ b) (hx : mindestAbstandCm a g = some x)
    (hy : mindestAbstandCm b g = some y) : x ≤ y := by
  have stufen : ∀ s t : Stufe, stufenRang s ≤ stufenRang t → ∀ x y, abstandStufe s g = some x → abstandStufe t g = some y → x ≤ y := by
    intro s t h x y hx hy
    cases s <;> cases t <;> cases g <;> simp [stufenRang, abstandStufe] at h hx hy <;> omega
  have rang : ∀ n, stufenRang (stufe n) = if n < 300 then 0 else if n ≤ 100000 then 1 else if n ≤ 200000 then 2 else 3 := by
    intro n
    unfold stufe
    split
    · rfl
    · split
      · rfl
      · split <;> rfl
  refine stufen (stufe a) (stufe b) ?_ x y hx hy
  rw [rang a, rang b]
  repeat' split
  all_goals omega

/-- Zur Schutzzone ab 200.000 Litern: Bei sonstigen Wänden nennt § 33 über 100.000 Liter keinen eigenen Abstand. -/
theorem sonstige_wand_ueber_hunderttausend :
    mindestAbstandCm 100000 .sonstigeWand = some 1200 ∧ mindestAbstandCm 100001 .sonstigeWand = none ∧
    mindestAbstandCm 100001 .gebaeudewandNichtBrandabschnittOderLagerung = some 2500 ∧
    mindestAbstandCm 200001 .gebaeudewandNichtBrandabschnittOderLagerung = none := by decide

/-- § 33 Abs 1 Satz 1: Außerhalb von Gebäuden oberirdisch nur im Industriegebiet und auf Lagerplätzen und Ländeflächen. `true`
heißt nur: Satz 1 schließt den Ort nicht aus; Satz 2 ff. verlangen weitere Voraussetzungen. -/
def freilagerOrtNichtAusgeschlossen (industriegebiet lagerplatzOderLaende : Bool) : Bool := industriegebiet || lagerplatzOderLaende

/-- § 33 Abs 5: Fassungsvermögen der Auffangwanne in Litern: bei kommunizierend verbundenen Behältern die gesamte Menge, bei
nicht verbundenen die Menge des größten; bei doppelwandigen Behältern mit Leckanzeige kann sie entfallen (0). -/
def wanneFreiL (kommunizierend doppelwandigMitLeckanzeige : Bool) (gesamtL groessterL : Nat) : Nat :=
  if doppelwandigMitLeckanzeige then 0 else if kommunizierend then gesamtL else groessterL

theorem wanne_frei :
    wanneFreiL true false 3000 1000 = 3000 ∧ wanneFreiL false false 3000 1000 = 1000 ∧
    wanneFreiL false true 3000 1000 = 0 ∧ freilagerOrtNichtAusgeschlossen false false = false := by decide

/-! ## § 34: Lagerräume -/

/-- § 34 Abs 8: Fassungsvermögen jeder Auffangwanne im Lagerraum. -/
inductive Aufstellung where
  | kommunizierend
  | getrennt
  | ortsveraenderlich
  deriving DecidableEq, Repr

/-- § 34 Abs 8 Z 1 bis 3 (Wannen entfallen, wenn ausschließlich doppelwandige Behälter mit Leckanzeige aufgestellt werden).
Bei ortsveränderlichen Behältern die Hälfte der Gesamtmenge, mindestens die des größten; bei ungerader Menge aufgerundet
(Lesart: die Hälfte muss ‚entsprochen‘ sein). -/
def wanneRaumL (nurDoppelwandig : Bool) (a : Aufstellung) (gesamtL groessterL : Nat) : Nat :=
  if nurDoppelwandig then 0
  else match a with
    | .kommunizierend => gesamtL
    | .getrennt => groessterL
    | .ortsveraenderlich => max ((gesamtL + 1) / 2) groessterL

/-- Bei ortsveränderlichen Behältern fasst die Wanne immer mindestens den größten Behälter und die halbe Menge. -/
theorem wanne_fass_mindestens_groesster (g k : Nat) :
    k ≤ wanneRaumL false .ortsveraenderlich g k ∧ g ≤ 2 * wanneRaumL false .ortsveraenderlich g k := by
  unfold wanneRaumL
  refine ⟨?_, ?_⟩
  · simp
    omega
  · simp
    omega

theorem wanne_raum :
    wanneRaumL false .ortsveraenderlich 1000 200 = 500 ∧ wanneRaumL false .ortsveraenderlich 1001 200 = 501 ∧
    wanneRaumL false .ortsveraenderlich 300 200 = 200 ∧ wanneRaumL true .kommunizierend 1000 1000 = 0 ∧
    wanneRaumL false .getrennt 1000 200 = 200 := by decide

/-- § 34 Abs 2 bis 4: Tür mindestens 80 cm breit; lichte Höhe mindestens 180 cm, mit Auffangwanne wegen unvermeidbarer
Raumhöhe mindestens 120 cm; Lüftungsquerschnitt mindestens 300 cm². Die Türqualität (El2 30-C, aufschlagend, versperrbar)
ist Eingabe `feuerschutztuer`. -/
def lagerraumAbmessungen (feuerschutztuer hoeheWegenWanneUnvermeidbar : Bool) (hoeheCm breiteCm lueftungCm2 : Nat) : Bool :=
  feuerschutztuer && decide (80 ≤ breiteCm) && decide ((if hoeheWegenWanneUnvermeidbar then 120 else 180) ≤ hoeheCm) &&
    decide (300 ≤ lueftungCm2)

/-- § 34 Abs 3 Satz 2 und 3: ab einer Wannentiefe von mehr als 60 cm Überstiegshilfen und Haltegriffe; senkrechte Einstiege
mit lichter Öffnung mindestens 70 cm x 90 cm. -/
def ueberstiegshilfenNoetig (wannentiefeCm : Nat) : Bool := decide (60 < wannentiefeCm)

/-- § 34 Abs 3 Satz 3: lichte Durchstiegsöffnung mindestens 70 cm mal 90 cm (gleich in welcher Lage). -/
def einstiegGross (a b : Nat) : Bool := (decide (70 ≤ a) && decide (90 ≤ b)) || (decide (90 ≤ a) && decide (70 ≤ b))

/-- § 34 Abs 5: Liegt der Fußboden tiefer als 3 m unter dem Umgebungsniveau, ist eine Raumdiagonal-Durchlüftung vorzusehen. -/
def diagonalLueftungNoetig (tiefeCm : Nat) : Bool := decide (300 < tiefeCm)

/-- § 34 Abs 9: seitlicher Abstand und Abstand zur Decke mindestens 50 cm um jeden Behälter; bis 20.000 Liter an zwei
zusammenstoßenden Seiten 15 cm; bis 2.000 Liter genügen 30 cm zur Decke. Bei Batteriebehältern gelten die Abstände nicht
zwischen den einzelnen Behältern. `seiteCm` ist der Abstand an den übrigen Seiten, `wandCm` an den beiden Wandseiten. -/
def lagerraumAbstaende (nennL seiteCm wandCm deckeCm : Nat) : Bool :=
  decide (50 ≤ seiteCm) && decide ((if nennL ≤ 20000 then 15 else 50) ≤ wandCm) &&
    decide ((if nennL ≤ 2000 then 30 else 50) ≤ deckeCm)

theorem lagerraum_grenzen :
    lagerraumAbmessungen true false 180 80 300 = true ∧ lagerraumAbmessungen true false 179 80 300 = false ∧
    lagerraumAbmessungen true true 120 80 300 = true ∧ lagerraumAbmessungen true true 119 80 300 = false ∧
    lagerraumAbmessungen true false 180 79 300 = false ∧ lagerraumAbmessungen true false 180 80 299 = false ∧
    lagerraumAbmessungen false false 200 90 400 = false ∧
    ueberstiegshilfenNoetig 60 = false ∧ ueberstiegshilfenNoetig 61 = true ∧ einstiegGross 70 90 = true ∧
    einstiegGross 90 70 = true ∧ einstiegGross 80 80 = false ∧
    diagonalLueftungNoetig 300 = false ∧ diagonalLueftungNoetig 301 = true := by decide

theorem lagerraum_abstand_grenzen :
    lagerraumAbstaende 20000 50 15 50 = true ∧ lagerraumAbstaende 20001 50 15 50 = false ∧
    lagerraumAbstaende 2000 50 15 30 = true ∧ lagerraumAbstaende 2001 50 15 30 = false ∧
    lagerraumAbstaende 1000 49 50 50 = false ∧ lagerraumAbstaende 1000 50 14 50 = false := by decide

/-! ## §§ 35 bis 37: Behälter, Lüftungsleitungen, Füllstellen -/

/-- § 35 Abs 3: ab mehr als 1.000 Liter Nenninhalt fester Füllanschluss und Lüftungsleitung; bei festem Füllanschluss eine
Überfüllsicherung. `true`: Die Pflichten sind erfüllt. -/
def fuellausstattungErfuellt (nennL : Nat) (festerAnschluss lueftungsleitung ueberfuellsicherung : Bool) : Bool :=
  (decide (nennL ≤ 1000) || (festerAnschluss && lueftungsleitung)) && (!festerAnschluss || ueberfuellsicherung)

/-- § 35 Abs 2: Messvorrichtung, außer der Behälter ist so durchscheinend, dass der Stand leicht feststellbar ist. -/
def messvorrichtungErfuellt (vorhanden durchscheinend : Bool) : Bool := vorhanden || durchscheinend

/-- § 36 Abs 6 und 7: Mündungen der Lüftungsleitungen mindestens 2 m zu Öffnungen von Abgasanlagen, Regenfallrohren und
öffenbaren Fenstern (horizontal) und mindestens 1 m zu Grundstücksgrenzen. -/
def muendungAbstaendeErfuellt (zuOeffnungenCm zuGrenzeCm : Nat) : Bool :=
  decide (200 ≤ zuOeffnungenCm) && decide (100 ≤ zuGrenzeCm)

/-- § 37 Abs 2: Füllstellen mindestens 5 m von Kanaleinlauföffnungen; allgemein zugängliche versperrbar. -/
def fuellstelleErfuellt (zuKanalCm : Nat) (allgemeinZugaenglich versperrbar : Bool) : Bool :=
  decide (500 ≤ zuKanalCm) && (!allgemeinZugaenglich || versperrbar)

theorem garagen_ausstattung_grenzen :
    fuellausstattungErfuellt 1000 false false false = true ∧ fuellausstattungErfuellt 1001 false false false = false ∧
    fuellausstattungErfuellt 1001 true true false = false ∧ fuellausstattungErfuellt 500 true false false = false ∧
    messvorrichtungErfuellt false true = true ∧ messvorrichtungErfuellt false false = false ∧
    muendungAbstaendeErfuellt 200 100 = true ∧ muendungAbstaendeErfuellt 199 100 = false ∧
    muendungAbstaendeErfuellt 200 99 = false ∧ fuellstelleErfuellt 500 true true = true ∧
    fuellstelleErfuellt 499 false false = false ∧ fuellstelleErfuellt 500 true false = false := by decide

/-! ## § 38: Zapfsäulen -/

/-- § 38 Abs 1 und 2: Abstände in cm, `zuWandNichtA2Cm` nur für Klasse III. Werden sie nicht eingehalten, dürfen sie an zwei
zusammenhängenden Seiten durch Schutzwände ersetzt werden, die den gleichen Schutz bieten. Die Wertung `schutzwaende` heißt:
An zwei zusammenhängenden Seiten (nicht an mehr oder an getrennten Seiten) stehen öffnungslose, standfeste, nichtbrennbare
Wände, die den gleichen Schutz bieten; `nein`, wenn keine vorhanden sind. -/
def zapfsaeuleAbstaende (k : Klasse) (zuGebaeudeCm zuOberirdischemBehaelterCm zuWandNichtA2Cm : Nat)
    (schutzwaende : Wertung) : Wertung :=
  if (match k with
    | .drei => decide (100 ≤ zuGebaeudeCm) && decide (100 ≤ zuWandNichtA2Cm)
    | _ => decide (500 ≤ zuGebaeudeCm) && decide (800 ≤ zuOberirdischemBehaelterCm)) then .ja
  else schutzwaende

/-- § 38 Abs 3: Betankungsfläche mindestens 12 cm höher, Sockel mindestens 30 cm vom Rand, 80 cm Umkreis frei für Wartung. -/
def zapfinselErfuellt (hoeheCm sockelRandCm freierUmkreisCm : Nat) : Bool :=
  decide (12 ≤ hoeheCm) && decide (30 ≤ sockelRandCm) && decide (80 ≤ freierUmkreisCm)

/-- § 38 Abs 5: Abfülleinrichtungen an gut durchlüfteten Orten, nicht in Räumen, deren Fußboden allseits tiefer als das Gelände
liegt, und nicht in Obergeschossen. -/
def aufstellortErfuellt (gutDurchlueftet allseitsTiefer obergeschoss : Bool) : Bool :=
  gutDurchlueftet && !allseitsTiefer && !obergeschoss

/-- § 38 Abs 6 Satz 1 und Abs 7: Im Umkreis von 8 m um Abfülleinrichtungen keine Kanaleinläufe ohne Abscheider, sofern
brennbare Flüssigkeiten eindringen können; im Umkreis von 5 m um Zapfsäulen für die Klassen I und II keine ortsfesten
Zündquellen und keine Öffnungen zu Räumen mit Zündquellen oder zu tieferen Räumen, Kellern, Gruben, Schächten und Kanälen.
`zumEinlaufCm`, `zurZuendquelleOderOeffnungCm`: Abstand zum nächsten solchen Punkt. -/
def umkreisErfuellt (k : Klasse) (eindringenMoeglich : Bool) (zumEinlaufCm zurZuendquelleOderOeffnungCm : Nat) : Bool :=
  (!eindringenMoeglich || decide (800 ≤ zumEinlaufCm)) && (k == .drei || decide (500 ≤ zurZuendquelleOderOeffnungCm))

theorem zapfsaeule_grenzen :
    zapfsaeuleAbstaende .eins 500 800 0 .nein = .ja ∧ zapfsaeuleAbstaende .zwei 499 800 0 .nein = .nein ∧
    zapfsaeuleAbstaende .eins 500 799 0 .offen = .offen ∧ zapfsaeuleAbstaende .drei 100 0 100 .nein = .ja ∧
    zapfsaeuleAbstaende .drei 100 0 99 .ja = .ja ∧ zapfinselErfuellt 12 30 80 = true ∧
    zapfinselErfuellt 11 30 80 = false ∧ zapfinselErfuellt 12 29 80 = false ∧ zapfinselErfuellt 12 30 79 = false ∧
    umkreisErfuellt .eins true 800 500 = true ∧ umkreisErfuellt .eins true 800 499 = false ∧
    umkreisErfuellt .drei true 800 0 = true ∧ umkreisErfuellt .drei true 799 500 = false ∧
    umkreisErfuellt .drei false 100 0 = true ∧ aufstellortErfuellt true false false = true ∧
    aufstellortErfuellt true false true = false ∧ aufstellortErfuellt true true false = false ∧
    aufstellortErfuellt false false false = false := by decide

/-- Dieselben Abstände mit Stichtag: vor dem 1. Jänner 2014 sagt das Modell nichts. -/
def zapfsaeuleAm (stichtag : Datum) (k : Klasse) (g b w : Nat) (schutzwaende : Wertung) : Option Wertung :=
  if !abRis stichtag then none else some (zapfsaeuleAbstaende k g b w schutzwaende)

theorem zapfsaeule_stichtag :
    zapfsaeuleAm ⟨2013, 12, 31⟩ .eins 500 800 0 .nein = none ∧ zapfsaeuleAm ⟨2014, 1, 1⟩ .eins 500 800 0 .nein = some .ja := by
  decide

-- § 33 Abs 1 und 2: die ganze Abstandstabelle (cm) bei je einer Menge in Z 1, 2 und 3.
example : [500, 150000, 300000].map (fun m => [Gegenueber.oeffnungsloseBrandwand, .oeffnungInBrandwand, .sonstigeWand,
      .gebaeudewandNichtBrandabschnittOderLagerung, .nachbargrenze].map (mindestAbstandCm m)) =
    [[some 100, some 500, some 1200, some 1200, some 1200],
     [some 500, some 1000, none, some 2500, some 2500],
     [some 500, some 1000, none, none, some 2500]] := by decide

end AustrianLawLean.WrGarG.Lagerung
