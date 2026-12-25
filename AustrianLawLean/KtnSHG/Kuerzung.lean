import AustrianLawLean.KtnSHG.Fassungen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck
/-!
# K-SHG 2021: Kürzung von Leistungen (§ 11)

Fassung: RIS, Stand 25. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 11
(`LKT40018060`, ab 1. Mai 2023; davor `LKT40015150`).

Zitate (wörtlich, Auszüge):
* **§ 11 Abs 2:** „Der Kürzung gemäß Abs. 1 Z 2 und 3 hat eine nachweisliche Ermahnung voranzugehen.“
* **§ 11 Abs 3 Satz 1:** „Die Kürzung hat stufenweise zunächst um 25 vH, in Folge um maximal 50 vH der jeweiligen Leistung nach § 12
  zu erfolgen.“
* **§ 11 Abs 3 Satz 2:** „Die Kürzung nach Abs. 1 Z 3 lit. a hat jedenfalls für einen Zeitraum von drei Monaten zu erfolgen.“
* **§ 11 Abs 4 Satz 2:** „Im Einzelfall darf bei Vorliegen sozialer Härte der Anspruchsverlust bis zu einer Höhe von maximal 50% des
  Differenzbetrages ausgeglichen werden.“
* **§ 11 Abs 5 Satz 1 (Auszug):** „darf die jeweilige Leistung nach § 12 um maximal 25 vH gekürzt werden, bis der Wert des
  verschenkten oder entgangenen Vermögens, abzüglich des Betrages nach § 8 Abs. 6 Z 3 erreicht wird, höchstens jedoch für zehn
  Jahre.“

Abs 1 lautet ‚darf gekürzt werden‘: Die Kürzung ist eine Befugnis; die Funktionen geben an, was sie höchstens darf.

## Geltungsbeginn
Vor dem 1. Jänner 2021 `none`. Abs 4 Satz 2 sagte in der Stammfassung „in Höhe von 50%“; seit 1. Mai 2023 heißt es „bis zu einer
Höhe von maximal 50%“.

## Rechtsprechung
Siehe `KtnSHG.Fassungen`: Treffer zum Gesetz gibt es unter der RIS-Abkürzung „SHG Krnt 2021“. LVwG Kärnten KLVwG-2448/12/2023
(8. Jänner 2024) betrifft eine Kürzung um 25 vH nach § 11; das entspricht der ersten Stufe (`ktn_rahmen_stufen`). Zum Härteausgleich des
Abs 4 haben wir keine Entscheidung gefunden.

## Lesarten
* **Abs 4 Satz 2 der Stammfassung** („in Höhe von 50%“): Die Hälfte selbst ist zulässig, ebenso nichts. Ob auch weniger als die Hälfte
  zulässig ist, lässt der Wortlaut offen (`ausgleichZulaessig` gibt dort `offen`). Mehr als die Hälfte ist nicht zulässig.

## Befunde
* **Die erste Stufe ist fest, die zweite eine Grenze (`ktn_rahmen_stufen`):** ‚zunächst um 25 vH, in Folge um maximal 50 vH‘.
* **Für die ‚weitergehende Kürzung‘ nennt der Text keine Obergrenze (`rahmen_ausnahme`):** Sie ist nur in Ausnahmefällen zulässig; das
  Modell gibt dort keinen Höchstsatz an, sondern `ueberFuenfzig`.
* **Die Schenkungskürzung ist doppelt begrenzt (`schenkung_hoechstens`):** Sie erreicht nie mehr als den Wert abzüglich sechs
  Richtsätze und läuft höchstens 120 Monate. Liegt der Wert nicht über sechs Richtsätzen, gibt es keine Kürzung
  (`schenkung_unter_freigrenze`).

## Nicht modelliert
* Ob die Gründe des Abs 1 vorliegen (Vorsatz, grobe Fahrlässigkeit, Pflichtverletzung): Tatsachen.
* Ob die Notlage durch die Schenkung oder den Erbverzicht selbst herbeigeführt, verstärkt oder verlängert wurde (Abs 5 Satz 1):
  Voraussetzung, die der Aufrufer prüft, bevor er `imZeitraum` und `schenkungSumme` anwendet.
* Abs 6 (Sicherung des dringenden Wohnbedarfs): Bedachtnahme ohne Rechenregel.
* Die Rundung der Cent-Beträge (der Text sagt nichts; die Division rundet ab, **Lesart**).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 11 K-SHG 2021 (Kürzung: Stufen, Anspruchsverlust, Schenkung) | `ktn_rahmen_stufen`, `ausgleich_fassungen`, `schenkung_hoechstens`
namespace AustrianLawLean.KtnSHG.Kuerzung
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnSHG.Fassungen

/-- Die Gründe des § 11 Abs 1. -/
inductive Grund where
  /-- Z 1: Notlage vorsätzlich oder grob fahrlässig selbst herbeigeführt. -/
  | selbstHerbeigefuehrt
  /-- Z 2: nicht alle gebotenen Handlungen zur Durchsetzung von Ansprüchen. -/
  | anspruecheNichtVerfolgt
  /-- Z 3 lit a: Pflichten nach § 16c Integrationsgesetz schuldhaft verletzt. -/
  | integrationspflicht
  /-- Z 3 lit b: vorgeschriebene arbeitsqualifizierende Maßnahme nicht erfüllt. -/
  | massnahmeNichtErfuellt
  /-- Z 3 im Übrigen: nicht zum zumutbaren Einsatz der Arbeitskraft bereit. -/
  | arbeitsunwillig
  deriving DecidableEq, Repr

/-- § 11 Abs 2: Vor der Kürzung nach Z 2 und 3 muss nachweislich ermahnt werden. -/
def ermahnungNoetig : Grund → Bool
  | .selbstHerbeigefuehrt => false
  | _ => true

/-- § 11 Abs 1 und 2: Darf aus diesem Grund (bei vorliegenden Tatsachen) gekürzt werden? `none` vor 2021. -/
def darfKuerzen (stichtag : Datum) (g : Grund) (nachweislichErmahnt : Bool) : Option Bool :=
  (fassung stichtag).map (fun _ => !ermahnungNoetig g || nachweislichErmahnt)

/-- Nur die Selbstverursachung braucht keine Ermahnung. -/
theorem ermahnung_grenze :
    darfKuerzen ⟨2026, 1, 1⟩ .selbstHerbeigefuehrt false = some true ∧ darfKuerzen ⟨2026, 1, 1⟩ .anspruecheNichtVerfolgt false = some false ∧
    darfKuerzen ⟨2026, 1, 1⟩ .anspruecheNichtVerfolgt true = some true ∧ darfKuerzen ⟨2026, 1, 1⟩ .integrationspflicht false = some false ∧
    darfKuerzen ⟨2026, 1, 1⟩ .arbeitsunwillig false = some false ∧ darfKuerzen ⟨2026, 1, 1⟩ .massnahmeNichtErfuellt true = some true := by decide

/-- Der Rahmen nach Abs 3. -/
inductive Rahmen where
  /-- Erste Stufe: Kürzung um 25 v. H. -/
  | erste
  /-- Folgestufe: höchstens 50 v. H. -/
  | bisFuenfzig
  /-- Weitergehende Kürzung in einem Ausnahmefall: über 50 v. H., ohne genannte Obergrenze. -/
  | ueberFuenfzig
  /-- Ob ein Ausnahmefall vorliegt, ist offen: bis 50 v. H. gedeckt, darüber offen. -/
  | ausnahmeOffen
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Rahmen der Kürzung. `erstmals` = noch nicht gekürzt; `ausnahmefall` = besondere Umstände (bei Z 3 etwa dreimalige
    Ermahnung ohne Bereitschaft). **Lesart:** Die ‚weitergehende Kürzung‘ ist eine über die Folgestufe hinaus. `none` vor 2021. -/
def rahmen (stichtag : Datum) (erstmals : Bool) (ausnahmefall : Wertung) : Option Rahmen :=
  (fassung stichtag).map (fun _ =>
    if erstmals then .erste else
    match ausnahmefall with
    | .ja => .ueberFuenfzig
    | .nein => .bisFuenfzig
    | .offen => .ausnahmeOffen)

theorem ktn_rahmen_stufen :
    rahmen ⟨2026, 1, 1⟩ true nein = some .erste ∧ rahmen ⟨2026, 1, 1⟩ false nein = some .bisFuenfzig := by decide

/-- **Lesart:** Die ‚weitergehende Kürzung‘ ist eine über die Folgestufe hinaus; bei der ersten Stufe ändert ein Ausnahmefall nichts. -/
theorem rahmen_ausnahme :
    rahmen ⟨2026, 1, 1⟩ false ja = some .ueberFuenfzig ∧ rahmen ⟨2026, 1, 1⟩ false offen = some .ausnahmeOffen ∧
    rahmen ⟨2026, 1, 1⟩ true ja = some .erste := by decide

/-- § 11 Abs 3 Satz 2: Hält die Dauer der Kürzung in Monaten die Mindestdauer ein? Bei Z 3 lit a mindestens drei Monate. Nur diese Grenze ist geprüft, nicht
    die Zulässigkeit der Kürzung im Übrigen. -/
def dauerZulaessig (stichtag : Datum) (g : Grund) (monate : Nat) : Option Bool :=
  (fassung stichtag).map (fun _ => g != .integrationspflicht || decide (3 ≤ monate))

theorem ktn_dauer_grenze :
    dauerZulaessig ⟨2026, 1, 1⟩ .integrationspflicht 2 = some false ∧ dauerZulaessig ⟨2026, 1, 1⟩ .integrationspflicht 3 = some true ∧
    dauerZulaessig ⟨2026, 1, 1⟩ .massnahmeNichtErfuellt 1 = some true := by decide

/-- § 11 Abs 4: Leistung bei verwirktem Anspruch aus anderen Gesetzen: was ohne den Anspruchsverlust gebühren würde, also der Bedarf
    abzüglich der (gedacht weiter fließenden) Leistung. -/
def leistungBeiVerlust (bedarfCent verwirktCent : Nat) : Nat := bedarfCent - verwirktCent

/-- § 11 Abs 4 Satz 2: Ist ein Härteausgleich in dieser Höhe zulässig? Ohne Härte nur 0. Stammfassung: Die Hälfte des
    Differenzbetrags ist zulässig, weniger ist `offen` (**Lesart** von „in Höhe von 50%“), mehr nicht; seit 1. Mai 2023: höchstens die
    Hälfte. -/
def ausgleichZulaessig (stichtag : Datum) (haerte : Wertung) (ausgleichCent differenzCent : Nat) : Option Wertung :=
  match fassung stichtag with
  | none => none
  | some f =>
      let hoehe : Wertung :=
        if ausgleichCent * 2 = differenzCent then ja
        else if ausgleichCent * 2 < differenzCent then (if f = .stamm then offen else ja)
        else nein
      some (oder (ofBool (ausgleichCent == 0)) (und haerte hoehe))

/-- Seit 2023 ist jeder Betrag bis zur Hälfte zulässig; vorher ist ein Betrag unter der Hälfte offen. Beide Grenzen. -/
theorem ausgleich_fassungen :
    ausgleichZulaessig ⟨2023, 4, 30⟩ ja 10000 40000 = some offen ∧ ausgleichZulaessig ⟨2023, 5, 1⟩ ja 10000 40000 = some ja ∧
    ausgleichZulaessig ⟨2023, 4, 30⟩ ja 0 40000 = some ja ∧ ausgleichZulaessig ⟨2023, 4, 30⟩ ja 19999 40000 = some offen ∧
    ausgleichZulaessig ⟨2023, 4, 30⟩ ja 20000 40000 = some ja ∧ ausgleichZulaessig ⟨2023, 4, 30⟩ ja 20001 40000 = some nein ∧
    ausgleichZulaessig ⟨2023, 4, 30⟩ nein 10000 40000 = some nein ∧ ausgleichZulaessig ⟨2023, 5, 1⟩ ja 20001 40000 = some nein ∧
    ausgleichZulaessig ⟨2026, 1, 1⟩ nein 1 40000 = some nein ∧
    ausgleichZulaessig ⟨2026, 1, 1⟩ offen 1 40000 = some offen := by decide

example : leistungBeiVerlust 100000 30000 = 70000 := by decide

/-- § 11 Abs 5: Liegt die Schenkung oder der Erbverzicht im Zeitraum? Innerhalb von drei Jahren vor Beginn des Bezugs von Leistungen nach
    § 12 (**Lesart:** der Tag genau drei Jahre davor zählt mit) oder während des Bezugs. `ende` = `none`: Bezug läuft. -/
def imZeitraum (stichtag beginnBezug : Datum) (ende : Option Datum) (schenkung : Datum) : Option Bool :=
  (fassung stichtag).map (fun _ =>
    (Datum.lt schenkung beginnBezug && Datum.le (DatumZurueck.monateZurueck beginnBezug 36) schenkung)
    || (Datum.le beginnBezug schenkung && ende.all (fun e => Datum.le schenkung e)))

/-- Drei Jahre davor zählt, ein Tag früher nicht; nach dem Ende des Bezugs zählt sie nicht. -/
theorem ktn_zeitraum_grenzen :
    imZeitraum ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ none ⟨2023, 3, 1⟩ = some true ∧ imZeitraum ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ none ⟨2023, 2, 28⟩ = some false ∧
    imZeitraum ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 9, 30⟩) ⟨2026, 9, 30⟩ = some true ∧
    imZeitraum ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2026, 9, 30⟩) ⟨2026, 10, 1⟩ = some false := by decide

/-- Die Befreiung nach § 11 Abs 5 Satz 2: keine Absicht glaubhaft gemacht oder soziale Härte. `ja` = die Kürzungsmöglichkeit entfällt. -/
def entfaellt (keineAbsichtGlaubhaft haerte : Wertung) : Wertung := oder keineAbsichtGlaubhaft haerte

example : entfaellt nein ja = ja ∧ entfaellt offen nein = offen := by decide

/-- Summe der Kürzungen nach `n` Kürzungsmonaten bei gleichbleibender Leistung: je Monat höchstens 25 v. H., zusammen höchstens der Wert
    abzüglich sechs Richtsätze, höchstens 120 Monate. -/
def schenkungSumme (leistungCent wertCent richtsatzCent n : Nat) : Nat :=
  min (min n 120 * (leistungCent * 25 / 100)) (wertCent - 6 * richtsatzCent)

/-- **Beide Deckel** für jede Zahl von Monaten. -/
theorem schenkung_hoechstens (l w r n : Nat) :
    schenkungSumme l w r n ≤ w - 6 * r ∧ schenkungSumme l w r n ≤ 120 * (l * 25 / 100) := by
  refine ⟨Nat.min_le_right _ _, Nat.le_trans (Nat.min_le_left _ _) ?_⟩
  exact Nat.mul_le_mul_right _ (Nat.min_le_right _ _)

/-- Nach 120 Monaten kommt nichts mehr dazu. -/
theorem schenkung_nach_zehn_jahren (l w r n : Nat) (h : 120 ≤ n) : schenkungSumme l w r n = schenkungSumme l w r 120 := by
  unfold schenkungSumme; rw [Nat.min_eq_right h, Nat.min_self]

/-- Ein Wert bis zu sechs Richtsätzen führt zu keiner Kürzung. -/
theorem schenkung_unter_freigrenze (l w r n : Nat) (h : w ≤ 6 * r) : schenkungSumme l w r n = 0 := by
  unfold schenkungSumme; rw [Nat.sub_eq_zero_of_le h, Nat.min_zero]

example : schenkungSumme 100000 700000 100000 3 = 75000 ∧ schenkungSumme 100000 700000 100000 5 = 100000 ∧
    schenkungSumme 100000 600000 100000 5 = 0 := by decide
example : schenkungSumme 100000 700000 100000 300 = schenkungSumme 100000 700000 100000 120 :=
  schenkung_nach_zehn_jahren _ _ _ 300 (by decide)
example : schenkungSumme 100000 600000 100000 7 = 0 := schenkung_unter_freigrenze _ _ _ 7 (by decide)

end AustrianLawLean.KtnSHG.Kuerzung
