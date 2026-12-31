import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Bautechnikgesetz 2013: Strafbestimmungen für Bauprodukte (§ 85)

Keine Rechtsauskunft. Siehe README.

Fassungen (RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000726): § 85 `LOO40015686` (1. Jänner 2015 bis 22. April 2026), `LOO40026816`
(23. April bis 31. Juli 2026, LGBl. Nr. 34/2026), `LOO40026991` (seit 1. August 2026, LGBl. Nr. 59/2026). Vor dem 1. Jänner 2015 wird
nicht geantwortet.

Zitate (wörtlich, Fassung seit 1. August 2026):
* **§ 85 Abs 3:** „mit Geldstrafe von mindestens 2.500 Euro und bis zu 50.000 Euro, im Fall der Uneinbringlichkeit mit
  Ersatzfreiheitsstrafe bis zu sechs Wochen“.
* **§ 85 Abs 4:** „Übertretungen nach Abs. 1 sind, soweit der dadurch geschaffene rechtswidrige Zustand anhält, Dauerdelikte. Die
  Frist für die Verfolgungsverjährung beginnt bei Dauerdelikten ab Herstellung des rechtskonformen Zustands zu laufen.“
* **§ 85 Abs 6:** „wenn diese Gegenstände mit einer Verwaltungsübertretung nach Abs. 1 Z 1, 2 und 5 bis 14 im Zusammenhang stehen“.

## Geltungsbeginn

Drei Fassungen mit verschiedenen Ziffern und Strafrahmen. Der Stichtag ist der Tag der Tat; bei einem Dauerdelikt das Ende des
rechtswidrigen Zustands (Lesart). Nach § 1 Abs 2 VStG gilt das für den Täter günstigere Recht zur Zeit der Entscheidung erster Instanz;
die Verschärfung 2026 (Mindeststrafe) ist nicht günstiger (beim Inkrafttreten der Novelle LGBl. Nr. 59/2026 anhängige Verwaltungsstrafverfahren sind nach den bisherigen Vorschriften weiterzuführen, Art II Abs 2), die frühere Obergrenze von 36 000 Euro kann günstiger sein. Das Modell
rechnet mit dem Recht der Tatzeit.

## Annahmen

1. Ziffern als Zahl 1 bis 16; `12a` ist der Konstruktor `z12a`.
2. Beträge in ganzen Cent. Eine Mindeststrafe 2 500 Euro gibt es erst seit 1. August 2026; die außerordentliche Milderung (§ 20 VStG)
   und das Absehen (§ 45 VStG) sind nicht berücksichtigt.

## Rechtsprechung

Am 31. Dezember 2026 wurde zu § 85 **keine** eigene Abfrage durchgeführt. Keine Entscheidung ist im Modell verwertet.

## Befunde

* Seit 1. August 2026 gilt für alle Tatbestände ein Rahmen von 2 500 bis 50 000 Euro; davor gab es kein Mindestmaß und zwei
  Höchstbeträge (36 000 bzw. 50 000 Euro) (`rahmen_je_fassung`).
* Verfall kann für Z 3 und 4 (Registrierungsbescheinigungen) auch heute nicht ausgesprochen werden (`verfall_heute`).

## Nicht modelliert

* Abs 2 (gleichgehaltene Kennzeichnung), Abs 5 (wem die Strafen zufließen); die Tatbestände selbst (Z 1 bis 16 als Wertung über den
  Sachverhalt); Verjährungsfristen des § 31 VStG.

## Stellen ohne Modell

@nicht-modelliert 20000726/p85/abs2: Gleichstellung von Orten der Kennzeichnung; die Subsumtion unter eine Ziffer ist Eingabe
@nicht-modelliert 20000726/p85/abs5: Zufluss und Verwendung der Geldstrafen, keine Rechtsfolge für die bestrafte Person
-/

-- Modultabelle: Oö. BauTG § 85 (Tatbestände, Strafrahmen, Dauerdelikt, Verfall, drei Fassungen) | `rahmen_je_fassung`, `verfall_heute`, `dauerdelikt_alle_seit_august`

namespace AustrianLawLean.OoeBauTG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der ältesten gelesenen Fassung. -/
def beginn : Datum := ⟨2015, 1, 1⟩
/-- Beginn der Fassung mit Z 12a (LGBl. Nr. 34/2026). -/
def beginnApril2026 : Datum := ⟨2026, 4, 23⟩
/-- Beginn der Fassung mit Mindeststrafe (LGBl. Nr. 59/2026). -/
def beginnAugust2026 : Datum := ⟨2026, 8, 1⟩

/-- Die Ziffern des § 85 Abs 1. -/
inductive Ziffer where
  /-- Ziffer 1 bis 16 (ohne 12a). -/
  | z (n : Nat)
  /-- Ziffer 12a. -/
  | z12a
  deriving DecidableEq, Repr

/-- Die Fassungen. -/
inductive Fassung where
  /-- 2015 bis April 2026. -/
  | alt
  /-- 23. April bis 31. Juli 2026. -/
  | april
  /-- Seit 1. August 2026. -/
  | august
  deriving DecidableEq, Repr

/-- Die Fassung am Tag der Tat; `none` vor 2015. -/
def fassung (stichtag : Datum) : Option Fassung :=
  if stichtag.lt beginn then none
  else if stichtag.lt beginnApril2026 then some .alt
  else if stichtag.lt beginnAugust2026 then some .april
  else some .august

/-- Enthält die Fassung die Ziffer?
    @key 20000726/p85/abs1 -/
def enthaelt (f : Fassung) : Ziffer → Bool
  | .z n => decide (1 ≤ n) && decide (n ≤ (match f with | .august => 16 | _ => 13))
  | .z12a => match f with | .alt => false | _ => true

/-- Der Strafrahmen. -/
structure Rahmen where
  /-- Mindeststrafe in Cent; `0`: keine. -/
  mindestCent : Nat
  /-- Höchststrafe in Cent. -/
  hoechstCent : Nat
  /-- Ersatzfreiheitsstrafe höchstens in Wochen; `none`: der Absatz nennt keine. -/
  ersatzWochen : Option Nat
  deriving DecidableEq, Repr

/-- Der Rahmen für eine Ziffer zur Tatzeit (§ 85 Abs 3). `none`: vor 2015 oder die Ziffer gibt es dann nicht. In den älteren
    Fassungen liegt die Z 12a innerhalb der ‚Z 6 bis 13‘.
    @key 20000726/p85/abs3 -/
def rahmen (stichtag : Datum) (x : Ziffer) : Option Rahmen :=
  match fassung stichtag with
  | none => none
  | some f =>
    if !enthaelt f x then none
    else match f with
      | .august => some ⟨250000, 5000000, some 6⟩
      | _ => match x with
        | .z n => if 6 ≤ n then some ⟨0, 5000000, some 6⟩ else some ⟨0, 3600000, none⟩
        | .z12a => some ⟨0, 5000000, some 6⟩

/-- Liegt ein Dauerdelikt vor (§ 85 Abs 4)? Seit August 2026 für alle Tatbestände, „soweit der dadurch geschaffene rechtswidrige
    Zustand anhält“ (Eingabe `zustandHaeltAn`). Davor nennt Abs 4 die Z 6 bis 12; zu den anderen Ziffern und zur Z 12a sagt er
    nichts (`offen`).
    @key 20000726/p85/abs4 -/
def dauerdelikt (stichtag : Datum) (x : Ziffer) (zustandHaeltAn : Wertung) : Wertung :=
  match fassung stichtag with
  | none => .offen
  | some f =>
    if !enthaelt f x then .offen
    else match f with
      | .august => zustandHaeltAn
      | _ => match x with
        | .z n => if 6 ≤ n ∧ n ≤ 12 then .ja else .offen
        | .z12a => .offen

/-- Kann Verfall ausgesprochen werden, soweit die Ziffer betroffen ist (§ 85 Abs 6)? Die weitere Bedingung (die Wirtschaftsakteurin
    oder der Wirtschaftsakteur stellt nicht sicher, dass die Bauprodukte nicht bereitgestellt werden) ist die zweite Eingabe.
    @key 20000726/p85/abs6 -/
def verfallMoeglich (stichtag : Datum) (x : Ziffer) (wirtschaftsakteurSicherstellt : Bool) : Option Bool :=
  match fassung stichtag with
  | none => none
  | some f =>
    if !enthaelt f x then none
    else
      let trifft := match f, x with
        | .august, .z n => decide (n = 1) || decide (n = 2) || (decide (5 ≤ n) && decide (n ≤ 14))
        | .august, .z12a => true
        | _, .z n => decide (6 ≤ n)
        | _, .z12a => true
      some (trifft && !wirtschaftsakteurSicherstellt)

/-! ## Sätze und Beispiele -/

/-- Befund: Der Rahmen je Fassung, an beiden Seiten der Stichtage. -/
theorem rahmen_je_fassung :
    rahmen ⟨2026, 4, 22⟩ (.z 1) = some ⟨0, 3600000, none⟩ ∧ rahmen ⟨2026, 4, 22⟩ (.z 6) = some ⟨0, 5000000, some 6⟩ ∧
    rahmen ⟨2026, 4, 23⟩ .z12a = some ⟨0, 5000000, some 6⟩ ∧ rahmen ⟨2026, 4, 22⟩ .z12a = none ∧
    rahmen ⟨2026, 7, 31⟩ (.z 1) = some ⟨0, 3600000, none⟩ ∧ rahmen ⟨2026, 8, 1⟩ (.z 1) = some ⟨250000, 5000000, some 6⟩ ∧
    rahmen ⟨2026, 7, 31⟩ (.z 14) = none ∧ rahmen ⟨2026, 8, 1⟩ (.z 16) = some ⟨250000, 5000000, some 6⟩ ∧
    rahmen ⟨2026, 8, 1⟩ (.z 17) = none ∧ rahmen ⟨2014, 12, 31⟩ (.z 1) = none ∧ rahmen ⟨2026, 8, 1⟩ (.z 0) = none := by decide

/-- Seit August 2026 ist jede Übertretung nach Abs 1 Dauerdelikt, soweit der Zustand anhält. -/
theorem dauerdelikt_alle_seit_august (stichtag : Datum) (h : fassung stichtag = some .august) (x : Ziffer)
    (hx : enthaelt .august x = true) (w : Wertung) : dauerdelikt stichtag x w = w := by
  unfold dauerdelikt
  rw [h]
  simp [hx]

example : dauerdelikt ⟨2026, 8, 1⟩ (.z 3) .ja = .ja :=
  dauerdelikt_alle_seit_august _ (by decide) _ (by decide) _

example : dauerdelikt ⟨2026, 8, 1⟩ (.z 3) .nein = .nein ∧ dauerdelikt ⟨2026, 7, 31⟩ (.z 6) .offen = .ja ∧
    dauerdelikt ⟨2026, 7, 31⟩ (.z 5) .ja = .offen ∧ dauerdelikt ⟨2026, 7, 31⟩ (.z 13) .ja = .offen ∧
    dauerdelikt ⟨2026, 7, 31⟩ .z12a .ja = .offen ∧ dauerdelikt ⟨2014, 1, 1⟩ (.z 6) .ja = .offen := by decide

example : rahmen ⟨2026, 4, 23⟩ .z12a = some ⟨0, 5000000, some 6⟩ ∧ verfallMoeglich ⟨2026, 4, 23⟩ .z12a false = some true := by
  decide

/-- Befund: Für Z 3 und 4 gibt es auch heute keinen Verfall; Z 1 und 2 sind erst seit August 2026 erfasst. -/
theorem verfall_heute :
    verfallMoeglich ⟨2026, 8, 1⟩ (.z 3) false = some false ∧ verfallMoeglich ⟨2026, 8, 1⟩ (.z 4) false = some false ∧
    verfallMoeglich ⟨2026, 8, 1⟩ (.z 1) false = some true ∧ verfallMoeglich ⟨2026, 7, 31⟩ (.z 1) false = some false ∧
    verfallMoeglich ⟨2026, 8, 1⟩ (.z 14) false = some true ∧ verfallMoeglich ⟨2026, 8, 1⟩ (.z 15) false = some false ∧
    verfallMoeglich ⟨2026, 8, 1⟩ .z12a false = some true ∧ verfallMoeglich ⟨2026, 8, 1⟩ (.z 6) true = some false ∧
    verfallMoeglich ⟨2014, 1, 1⟩ (.z 6) false = none := by decide

end AustrianLawLean.OoeBauTG.Strafen
