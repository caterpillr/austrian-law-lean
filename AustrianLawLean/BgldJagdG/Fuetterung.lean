import AustrianLawLean.BgldJagdG.Verbote

/-!
# Burgenländisches Jagdgesetz 2017: Wildfütterung, Kirrung und Abhalten des Wildes (§§ 88, 104)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Jagdgesetz 2017, (Gesetzesnummer `20001124`), abgefragt am 29. Dezember 2026:
§ 3 (`LBG40026681`), § 88 (`LBG40023402`), § 89 (`LBG40026692`), § 104 (`LBG40018992`), § 105 (`LBG40018993`), § 162 (`LBG40026696`).

Zitate:
* **§ 88 Abs 1:** „In der Zeit von 1. April bis 30. September besteht ein generelles Fütterungsverbot für Schalenwild.“
* **§ 88 Abs 3:** „mit einer maximalen Menge von täglich einem Kilogramm artgerechter Futtermittel je Kirrung“
* **§ 88 Abs 3:** „Je angefangener 100 ha Wald-, Schilf- oder anderer unproduktiver Flächen dürfen höchstens drei Kirrungen mit einem
  Mindestabstand von 200 m zu landwirtschaftlich genutzten Flächen betrieben werden.“
* **§ 88 Abs 7:** „Verboten ist das Verabreichen von Futter und Salz in Niederwaldbeständen unter zehn Jahren und in Hochwaldbeständen
  unter 30 Jahren.“
* **§ 88 Abs 7:** „Die Vorlage auf Kirrungen hat derart zu erfolgen, dass eine Aufnahme des Futters durch Wildwiederkäuer nicht möglich
  ist.“
* **§ 3 Abs 6:** „Eine Kirrung dient der punktuellen Anlockung von Wild außerhalb von Fütterungen durch Vorlage geringer Mengen
  artgerechter Futtermittel, um das Wild zu beobachten oder zu erlegen.“
* **§ 89 Abs 1:** „nur mit Zustimmung der Grundeigentümerin oder des Grundeigentümers gestattet“
* **§ 88 Abs 8:** „im Umkreis von 200 m kein Hochstand errichtet sein darf“
* **§ 88 Abs 9:** „Die Bestimmungen des Abs. 1 bis 8 gelten nicht für umfriedete Eigenjagdgebiete und Wildgehege.“
* **§ 104 Abs 1:** „wobei die Verwendung von Stacheldraht verboten ist“
* **§ 104 Abs 4:** „jedoch nicht unter Benützung von Hunden fernzuhalten und daraus zu vertreiben“
* **§ 162 Abs 2:** „mit einer Geldstrafe von 36 Euro bis 1 800 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe von 24 Stunden
  bis zu vier Wochen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

LVwG Burgenland 18. 12. 2024, E 025/15/2023.020/012 (ECLI:AT:LVWGBU:2024:E.025.15.2023.020.012) gibt § 88 Abs 1 bei einer
Abschussplanung wieder, ohne ihn auszulegen. Keine auslegende Entscheidung zu §§ 88 oder 104 gefunden (abgefragt am 29. Dezember
2026: VwGH und LVwG, Suche nach der Norm; Volltext ‚Wildfütterung Burgenland Kirrung‘). Das belegt nicht, dass es keine gibt.

## Befunde

* **Sommerverbot (`sommer_nie_zugelassen`):** Von April bis September lässt § 88 Abs 1 keine Fütterung von Schalenwild zu. Daneben
  stehen die Kirrung für Schwarzwild (Abs 3), die Ablenkungsfütterung im Wald (Abs 8), die Notzeit (Abs 4) und die umfriedeten
  Gebiete (Abs 9). Eine Verordnung gegen Wildkrankheiten kann Ausnahmen von § 88 anordnen (§ 94 Abs 2).
* **Kirrungen je Fläche (`kirrungen_je_angefangene_100ha`):** Schon ein angefangenes Hundert Hektar zählt voll: 101 ha erlauben sechs
  Kirrungen.
* **Winter ohne Aufzählung:** § 88 Abs 1 erlaubt von Oktober bis März bestimmtes Futter für Wildwiederkäuer. Ob anderes Futter dann
  verboten ist, sagt der Absatz nicht; das Modell antwortet dort „nicht geregelt“.
* **Ablenkungsfütterung im Sommer:** Abs 8 nennt das Verhältnis zum Sommerverbot des Abs 1 nicht; gerechnet werden nur die
  Voraussetzungen des Abs 8.

## Spannungen

**Welche Zustimmung § 105 Abs 3 Satz 2 meint.** § 105 Abs 3 Satz 2: „erfolgen Kirrungen ohne schriftliche Zustimmung gemäß § 88
Abs. 1, so hat der oder die Jagdausübungsberechtigte den Wildschaden zur Gänze zu tragen“.

* § 88 Abs 1 nennt keine Zustimmung, er regelt das Fütterungsverbot und das Winterfutter.
* Eine schriftliche Zustimmung nennt § 88 Abs 3 (Bewirtschafter beim Unterschreiten von 200 m); die Zustimmung der
  Grundeigentümerin oder des Grundeigentümers zu Kirrungen verlangt § 89 Abs 1, ohne Schriftform. Welche gemeint ist, sagt der
  Text nicht; die Rechtsfolge rechnet `Wildschaden` mit der Eingabe, ob schriftlich zugestimmt wurde.

## Lesarten

* Der Satz des § 88 Abs 7 zur Vorlage auf Kirrungen ist wörtlich allgemein gefasst und wird für jede Kirrung verlangt, nicht nur
  im jungen Waldbestand.
* `nachAbs1Zugelassen` sagt nur, dass § 88 Abs 1 das Futter nennt. Das Verbot im jungen Waldbestand (§ 88 Abs 7, `imWaldVerboten`)
  und die Zustimmung oder Bewilligung für Futterstellen (§ 89 Abs 1) sind damit nicht geprüft.

## Geltungsbeginn

§ 88 gilt in der gerechneten Fassung seit 27. Februar 2021 (LGBl. Nr. 8/2021); die Fassung davor regelte die Fütterung anders und
wird nicht gerechnet. `kirrungZulaessig` hat keinen Tag und gilt für die Fassung ab diesem Tag. Die Sätze des § 89 Abs 1 zu Zustimmung und Bewilligung lauten in allen Fassungen seit 1. Mai 2017 gleich. § 104 gilt seit 1. Mai 2017, wird hier aber mit demselben Tag geführt wie das Modul. Der Strafrahmen ist der
der seit 4. Juli 2024 geltenden Fassung des § 162. Die Formen `…Am` geben für frühere Tage `none`.

## Nicht modelliert

* § 88 Abs 2 außer der Höchstmenge je Haufen, Abs 4 (Notzeit: die Verordnung der Bezirksverwaltungsbehörde ist Eingabe, ihr Inhalt
  nicht), Abs 5 und 6, die Vorlageart in Trommeln über die Wertung der Lockmenge hinaus; § 104 Abs 2 und 3, Wildschaden.
* § 89 Abs 2 bis 4 (Wege, Einsprünge, Entfernung); ob eine Zustimmung nach § 89 Abs 1 auch für eine bloße Ablenkungsfütterung
  nötig ist. Verordnungen nach § 88 Abs 5; Verordnungen und Bescheide gegen Wildkrankheiten (§ 94 Abs 2 und 3), die
  Ausnahmen von §§ 88 und 89 Abs 3 anordnen können; die Notzeit nach § 3 Abs 7 (Eingabe). Verschulden, Strafbemessung, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 88, 89, 104 Burgenländisches Jagdgesetz 2017: Sommerverbot, Kirrung 1 kg und drei je 100 ha, Jungwald, Ablenkungsfütterung, Vertreiben ohne Hunde | `sommer_nie_zugelassen`, `kirrungen_je_angefangene_100ha`

namespace AustrianLawLean.BgldJagdG.Fuetterung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tag, seit dem die hier gerechnete Regel gilt. -/
def geltungAb : Datum := ⟨2021, 2, 27⟩

/-- Gibt das Ergebnis nur für Tage ab `geltungAb` weiter; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if Datum.le geltungAb stichtag then some x else none

/-- Schalenwild, soweit § 88 es unterscheidet. -/
inductive Wild where
  | wiederkaeuer
  | schwarzwild
  deriving DecidableEq, Repr

/-- § 88 Abs 1: Futterarten. -/
inductive Futter where
  /-- Blattreiches Heu oder Grummet. -/
  | heu
  | grassilage
  | maissilage
  /-- Kraftfutterration; `true`: in Verbindung mit Heu. -/
  | kraftfutter (mitHeu : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- § 88 Abs 1: das für den Winter genannte Futter. -/
def winterfutter : Futter → Bool
  | .heu | .grassilage | .maissilage => true
  | .kraftfutter h => h
  | .anderes => false

/-- § 88 Abs 1: April bis September. -/
def sommer (tag : Datum) : Bool := decide (4 ≤ tag.monat ∧ tag.monat ≤ 9)

/-- Ergebnis für eine Fütterung von Schalenwild außerhalb von Kirrung und Ablenkungsfütterung. -/
inductive Fuetterung where
  | verboten
  /-- Von § 88 Abs 1 für den Winter genannt; § 88 Abs 7 und § 89 Abs 1 sind gesondert zu prüfen. -/
  | nachAbs1Zugelassen
  /-- Die Verordnung nach Abs 4 schreibt Futter und Vorlage vor. -/
  | notzeitVerordnung
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 88 Abs 1, 4 und 9: Wie behandelt § 88 Abs 1 die Fütterung von Schalenwild? `notzeit`: eine Notzeit (§ 3 Abs 7) mit
    Verordnung nach Abs 4. `none`: umfriedetes Eigenjagdgebiet oder Wildgehege (Abs 9, die Regeln
    gelten nicht) oder kein Kalendertag. Gemeint ist die Fütterung durch die Jagdausübungsberechtigten; Jagdfremden ist jedes Füttern
    verboten (§ 101 Abs 6, `Betreten`). -/
def schalenwildFuettern (umfriedet notzeit : Bool) (tag : Datum) (w : Wild) (f : Futter) (geeigneteEinrichtung : Bool) :
    Option Fuetterung :=
  if umfriedet || !tag.gueltig then none
  else if notzeit then some .notzeitVerordnung
  else if sommer tag then some .verboten
  else if w == .wiederkaeuer && winterfutter f && geeigneteEinrichtung then some .nachAbs1Zugelassen
  else some .nichtGeregelt

/-- `schalenwildFuettern` zum Tag der Fütterung; `none` auch für Tage vor `geltungAb`. -/
def schalenwildFuetternAm (tag : Datum) (umfriedet notzeit : Bool) (w : Wild) (f : Futter) (geeigneteEinrichtung : Bool) :
    Option Fuetterung :=
  (amStichtag tag (schalenwildFuettern umfriedet notzeit tag w f geeigneteEinrichtung)).join

/-- § 88 Abs 3: Höchstzahl der Kirrungen je angefangene 100 ha Wald-, Schilf- oder unproduktiver Fläche. -/
def kirrungenHoechstens (hektar : Nat) : Nat := 3 * ((hektar + 99) / 100)

/-- Eine Kirrung für Schwarzwild (§ 88 Abs 3 und 7). -/
structure Kirrung where
  /-- Vorgelegte Menge je Tag in Gramm, über alle Stellen der Kirrung. -/
  grammJeTag : Nat
  artgerecht : Wertung
  /-- Vorlage in Trommel oder Futterkiste. -/
  inTrommelOderKiste : Bool
  /-- Dort gelangen nur Lockmengen zur Vorlage. -/
  nurLockmenge : Wertung
  aufLandwirtschaftlicherFlaeche : Bool
  /-- Abstand zu landwirtschaftlich genutzten Flächen in Metern. -/
  abstandMeter : Nat
  /-- Schriftliche Zustimmung aller betroffenen Bewirtschafter als Übereinkommen nach § 105 Abs 4. -/
  zustimmung : Bool
  /-- Zahl der Kirrungen auf der Fläche, diese mitgezählt. -/
  anzahl : Nat
  /-- Wald-, Schilf- und unproduktive Fläche in Hektar. -/
  hektar : Nat
  /-- Wildwiederkäuer können das Futter nicht aufnehmen (§ 88 Abs 7). -/
  wiederkaeuerSicher : Bool
  /-- § 89 Abs 1: Zustimmung der Grundeigentümerin oder des Grundeigentümers zur Kirrung. -/
  grundeigentuemerZustimmt : Bool
  /-- § 89 Abs 1: Bewilligung der Bezirksverwaltungsbehörde an Stelle der Zustimmung. -/
  behoerdlichBewilligt : Bool
  /-- Umfriedetes Eigenjagdgebiet oder Wildgehege (§ 88 Abs 9). -/
  umfriedet : Bool
  /-- § 3 Abs 6: punktuelle Anlockung durch Vorlage geringer Mengen, um das Wild zu beobachten oder zu erlegen. -/
  zweckNachAbs6 : Wertung

/-- §§ 3 Abs 6, 88 Abs 3 und 7, 89 Abs 1: Ist die Kirrung zulässig? Steht ein Mangel fest, `nein`, auch wenn eine Wertung offen ist.
    `none`: umfriedetes Gebiet, § 88 gilt dort nicht (Abs 9). -/
def kirrungZulaessig (k : Kirrung) : Option Wertung :=
  if k.umfriedet then none else some (Wertung.und
    (Wertung.ofBool (decide (k.grammJeTag ≤ 1000) && !k.aufLandwirtschaftlicherFlaeche &&
      (decide (200 ≤ k.abstandMeter) || k.zustimmung) && decide (k.anzahl ≤ kirrungenHoechstens k.hektar) &&
      k.wiederkaeuerSicher && (k.grundeigentuemerZustimmt || k.behoerdlichBewilligt)))
    (Wertung.und k.zweckNachAbs6 (Wertung.und k.artgerecht (if k.inTrommelOderKiste then k.nurLockmenge else .ja))))

/-- § 88 Abs 7: Bestand, in dem Futter und Salz verboten sind. -/
def jungbestand (niederwald : Bool) (bestandsalter : Nat) : Bool :=
  if niederwald then decide (bestandsalter < 10) else decide (bestandsalter < 30)

/-- § 88 Abs 7 und 9: Ist Futter oder Salz im Bestand verboten? Ausgenommen sind Kirrungen (dann `kirrungZulaessig`), Salz allein
    und umfriedete Gebiete. `false` heißt nur: nicht nach diesem Verbot. -/
def imWaldVerboten (umfriedet niederwald : Bool) (bestandsalter : Nat) (kirrung nurSalz : Bool) : Bool :=
  !umfriedet && jungbestand niederwald bestandsalter && !kirrung && !nurSalz

/-- § 88 Abs 8: Ablenkungsfütterung. -/
structure Ablenkung where
  /-- Tag, an dem die Ablenkungsfütterung besteht. -/
  tag : Datum
  imWald : Bool
  /-- Entfernung des nächsten Hochstands in Metern. -/
  hochstandMeter : Nat
  grammJeTag : Nat
  /-- Unmittelbar neben Straße, Weg oder Waldschneise. -/
  nebenWegen : Wertung
  /-- Der Bezirksverwaltungsbehörde vor der Errichtung lagegenau benannt. -/
  vorabBenannt : Bool
  /-- Niederwald unter zehn oder Hochwald unter 30 Jahren (§ 88 Abs 7). -/
  imJungbestand : Bool
  /-- Umfriedetes Eigenjagdgebiet oder Wildgehege (§ 88 Abs 9). -/
  umfriedet : Bool

/-- § 88 Abs 7 bis 9: die Voraussetzungen der Ablenkungsfütterung, mit dem Futterverbot im jungen Bestand. Ein Hochstand in genau
    200 m ist offen. `nein` heißt: keine Ablenkungsfütterung nach Abs 8. `none`: umfriedetes Gebiet (Abs 9), kein Kalendertag oder ein
    Tag vor `geltungAb` (die frühere Fassung nannte den 1. März bis 1. November). -/
def ablenkungNachAbs8 (a : Ablenkung) : Option Wertung :=
  if a.umfriedet || !a.tag.gueltig || !Datum.le geltungAb a.tag then none else some (Wertung.und
    (Wertung.ofBool (decide (3 ≤ a.tag.monat ∧ a.tag.monat ≤ 10) && a.imWald && decide (a.grammJeTag ≤ 1000) && a.vorabBenannt &&
      !a.imJungbestand && decide (200 ≤ a.hochstandMeter)))
    (Wertung.und (if a.hochstandMeter = 200 then .offen else .ja) (Wertung.nicht a.nebenWegen)))

/-- § 88 Abs 2: flächige Vorlage von Kleinmengen in Haufen bis drei Kilogramm, ausschließlich für Feldhasen. -/
def haufenFuerHasen (gramm : Nat) (nurFeldhasen : Bool) : Bool := nurFeldhasen && decide (gramm ≤ 3000)

/-- § 104 Abs 1 und 4: Mittel gegen das Wild auf den Kulturen. -/
inductive Mittel where
  | zaunGitterMauer (stacheldraht : Bool)
  /-- Personen, Klappern, Wildscheuchen, Nachtfeuer. -/
  | vertreiben
  | hunde
  | schreckschuss
  deriving DecidableEq, Repr

/-- § 104 Abs 1 und 4: Ist das Mittel auf dem eigenen Grundstück erlaubt? Blinde Schreckschüsse nennt Abs 4 nur für die Hüterin
    oder den Hüter im Weingartengebiet; für andere ist das Ergebnis `offen`. -/
def abhaltenErlaubt (m : Mittel) (hueterImWeingarten : Bool) : Wertung :=
  match m with
  | .zaunGitterMauer s => Wertung.ofBool (!s)
  | .vertreiben => .ja
  | .hunde => .nein
  | .schreckschuss => if hueterImWeingarten then .ja else .offen

/-- § 162 Abs 2 Z 15: Geldstrafe in Euro für Jagdausübungsberechtigte, `(mindest, höchst)`. -/
def strafrahmenFuetterung : Nat × Nat := (36, 1800)

/-- Der Erste des Monats `m` im Jahr 2027, für die Beispiele. -/
def beispieltag (m : Nat) : Datum := ⟨2027, m, 1⟩

/-- § 88 Abs 1: Von April bis September ist Futter für Schalenwild außerhalb von Kirrung und Ablenkungsfütterung nie zugelassen. -/
theorem sommer_nie_zugelassen (umfriedet notzeit : Bool) (tag : Datum) (w : Wild) (f : Futter) (e : Bool)
    (h : sommer tag = true) : schalenwildFuettern umfriedet notzeit tag w f e ≠ some .nachAbs1Zugelassen := by
  unfold schalenwildFuettern
  split
  · simp
  · split
    · simp
    · simp

example : schalenwildFuettern false false (beispieltag 4) .wiederkaeuer .heu true = some .verboten ∧
    schalenwildFuettern false false (beispieltag 9) .schwarzwild .anderes true = some .verboten ∧
    schalenwildFuettern false false (beispieltag 10) .wiederkaeuer .heu true = some .nachAbs1Zugelassen ∧
    schalenwildFuettern false false (beispieltag 3) .wiederkaeuer (.kraftfutter true) true = some .nachAbs1Zugelassen ∧
    schalenwildFuettern false false (beispieltag 1) .wiederkaeuer (.kraftfutter false) true = some .nichtGeregelt ∧
    schalenwildFuettern false false (beispieltag 1) .wiederkaeuer .heu false = some .nichtGeregelt ∧
    schalenwildFuettern false false (beispieltag 1) .schwarzwild .maissilage true = some .nichtGeregelt ∧
    schalenwildFuettern false true (beispieltag 6) .wiederkaeuer .heu true = some .notzeitVerordnung ∧
    schalenwildFuettern true false (beispieltag 6) .wiederkaeuer .heu true = none ∧
    schalenwildFuettern false false (beispieltag 0) .wiederkaeuer .heu true = none ∧
    schalenwildFuettern false false (beispieltag 13) .wiederkaeuer .heu true = none := by decide

/-- § 88 Abs 3: Jedes angefangene Hundert zählt voll. -/
theorem kirrungen_je_angefangene_100ha (n : Nat) (r : Nat) (h1 : 0 < r) (h2 : r ≤ 100) :
    kirrungenHoechstens (100 * n + r) = 3 * (n + 1) := by
  unfold kirrungenHoechstens; omega

example : kirrungenHoechstens 0 = 0 ∧ kirrungenHoechstens 1 = 3 ∧ kirrungenHoechstens 100 = 3 ∧ kirrungenHoechstens 101 = 6 := by decide

/-- Muster: eine zulässige Kirrung. -/
def musterKirrung : Kirrung :=
  { grammJeTag := 1000, artgerecht := .ja, inTrommelOderKiste := false, nurLockmenge := .offen, aufLandwirtschaftlicherFlaeche := false,
    abstandMeter := 200, zustimmung := false, anzahl := 3, hektar := 100, wiederkaeuerSicher := true, grundeigentuemerZustimmt := true,
    behoerdlichBewilligt := false, umfriedet := false, zweckNachAbs6 := .ja }

/-- § 88 Abs 3: Auf landwirtschaftlich genutzter Fläche ist die Kirrung nie zulässig, auch mit Zustimmung. -/
theorem kirrung_nie_auf_acker (k : Kirrung) (h : k.aufLandwirtschaftlicherFlaeche = true) (hu : k.umfriedet = false) :
    kirrungZulaessig k = some .nein := by
  unfold kirrungZulaessig
  simp [h, hu, Wertung.ofBool, Wertung.und]

example : kirrungZulaessig musterKirrung = some .ja ∧
    kirrungZulaessig { musterKirrung with grammJeTag := 1001 } = some .nein ∧
    kirrungZulaessig { musterKirrung with abstandMeter := 199 } = some .nein ∧
    kirrungZulaessig { musterKirrung with abstandMeter := 199, zustimmung := true } = some .ja ∧
    kirrungZulaessig { musterKirrung with anzahl := 4 } = some .nein ∧
    kirrungZulaessig { musterKirrung with inTrommelOderKiste := true } = some .offen ∧
    kirrungZulaessig { musterKirrung with artgerecht := .offen } = some .offen ∧
    kirrungZulaessig { musterKirrung with wiederkaeuerSicher := false } = some .nein ∧
    kirrungZulaessig { musterKirrung with grundeigentuemerZustimmt := false } = some .nein ∧
    kirrungZulaessig { musterKirrung with grundeigentuemerZustimmt := false, behoerdlichBewilligt := true } = some .ja ∧
    kirrungZulaessig { musterKirrung with zweckNachAbs6 := .offen } = some .offen ∧
    kirrungZulaessig { musterKirrung with zweckNachAbs6 := .nein } = some .nein ∧
    kirrungZulaessig { musterKirrung with umfriedet := true } = none := by decide

example : imWaldVerboten false true 9 false false = true ∧ imWaldVerboten false true 10 false false = false ∧
    imWaldVerboten false false 29 false false = true ∧ imWaldVerboten false false 30 false false = false ∧
    imWaldVerboten false false 5 false true = false ∧ imWaldVerboten false false 5 true false = false ∧
    imWaldVerboten true false 5 false false = false := by decide

/-- Muster: eine Ablenkungsfütterung nach Abs 8. -/
def musterAblenkung : Ablenkung :=
  { tag := ⟨2027, 3, 1⟩, imWald := true, hochstandMeter := 201, grammJeTag := 1000, nebenWegen := .nein, vorabBenannt := true,
    imJungbestand := false, umfriedet := false }

example : ablenkungNachAbs8 musterAblenkung = some .ja ∧
    ablenkungNachAbs8 { musterAblenkung with tag := ⟨2027, 2, 28⟩ } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with tag := ⟨2027, 10, 31⟩ } = some .ja ∧
    ablenkungNachAbs8 { musterAblenkung with tag := ⟨2027, 11, 1⟩ } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with hochstandMeter := 200 } = some .offen ∧
    ablenkungNachAbs8 { musterAblenkung with hochstandMeter := 199 } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with grammJeTag := 1001 } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with imWald := false } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with vorabBenannt := false } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with imJungbestand := true } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with umfriedet := true } = none ∧
    ablenkungNachAbs8 { musterAblenkung with tag := ⟨2019, 11, 1⟩ } = none ∧
    ablenkungNachAbs8 { musterAblenkung with tag := ⟨2021, 2, 26⟩ } = none ∧
    ablenkungNachAbs8 { musterAblenkung with tag := ⟨2021, 2, 27⟩ } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with tag := ⟨2027, 13, 1⟩ } = none ∧
    ablenkungNachAbs8 { musterAblenkung with nebenWegen := .ja } = some .nein ∧
    ablenkungNachAbs8 { musterAblenkung with nebenWegen := .offen } = some .offen := by decide

example : haufenFuerHasen 3000 true = true ∧ haufenFuerHasen 3001 true = false ∧ haufenFuerHasen 100 false = false := by decide

example : abhaltenErlaubt .hunde true = .nein ∧ abhaltenErlaubt (.zaunGitterMauer true) false = .nein ∧
    abhaltenErlaubt (.zaunGitterMauer false) false = .ja ∧ abhaltenErlaubt .vertreiben false = .ja ∧
    abhaltenErlaubt .schreckschuss true = .ja ∧ abhaltenErlaubt .schreckschuss false = .offen := by decide

example : schalenwildFuetternAm ⟨2021, 2, 26⟩ false false .wiederkaeuer .heu true = none ∧
    schalenwildFuetternAm ⟨2021, 2, 27⟩ false false .wiederkaeuer .heu true = some .nachAbs1Zugelassen := by decide

end AustrianLawLean.BgldJagdG.Fuetterung
