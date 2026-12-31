import AustrianLawLean.MilStG.Rahmen

/-!
# Militärstrafgesetz 1970: besondere Dienstpflichtverletzung im Einsatz (§ 38 MilStG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 10005361. § 38 erhöht den Strafrahmen für Taten im Einsatz, die ein verwerflicher Beweggrund oder eine besondere
Folge begleitet. Welche Tat nach den §§ 7 bis 37 vorliegt, gibt der Aufrufer als `Delikt` an (die Voraussetzungen der Bestimmung selbst
müssen erfüllt sein); ‚erster‘ und ‚zweiter Fall‘ sind die Fälle, wie § 38 sie nennt.

Fassung: RIS, Bundesrecht, Militärstrafgesetz, Gesetzesnummer `10005361`: § 38 (`NOR12059552`), seit 1. Jänner 1998. Abgerufen am
29. Dezember 2026.

## Geltungsbeginn

Eine Tat vor dem 1. Jänner 1998 ist `offen`.

## Zitate

* **§ 38 Abs 2 MilStG:** „Wer aus einem verwerflichen Beweggrund 1. im Einsatz nach § 2 Abs. 1 lit. a WG eine der im Abs. 1 angeführten
  nach diesem Bundesgesetz strafbaren Handlungen begeht oder 2. im Einsatz seine Dienstpflicht verletzt und dadurch, wenn auch nur
  fahrlässig, eine der im Abs. 1 unter Z 1 und 2 bezeichneten Folgen herbeiführt, ist mit Freiheitsstrafe von einem bis zu fünf Jahren
  zu bestrafen.“
* **§ 38 Abs 5 MilStG:** „Die vorstehenden Absätze sind nicht anzuwenden, wenn die Tat nach anderen Bestimmungen mit strengerer Strafe
  bedroht ist; sind die vorstehenden Bestimmungen anzuwenden, so ist die gleichzeitige Anwendung einer anderen Strafbestimmung dieses
  Bundesgesetzes ausgeschlossen.“
* **§ 38 Abs 6 MilStG:** „Einem verwerflichen Beweggrund steht es gleich, wenn der Täter aus Furcht vor persönlicher Gefahr handelt,
  obwohl er nach seinen soldatischen Pflichten dazu verhalten ist, sich der Gefahr auszusetzen.“

## Rechtsprechung

Abfrage (31. 12. 2026, nur Rechtssätze, „MilStG § 38“, Justiz): 0 Treffer.

## Befunde

* Abs 1, Abs 2 Z 1, Abs 3 und Abs 4 gelten nur im Einsatz nach § 2 Abs 1 lit a WG (militärische Landesverteidigung), Abs 2 Z 2 in
  **jedem** Einsatz (`abs2z2_jeder_einsatz`).
* Abs 1 verlangt eine besondere Folge, Abs 2 Z 1 nur den Beweggrund; Abs 3 und 4 verlangen Beweggrund **oder** Folge; Abs 2 Z 2 verlangt
  beides (`abs2z2_braucht_beides`).
* **Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
  * Abs 3 nennt ‚§ 12‘, ‚§ 24 Abs 2 erster Fall‘ und ‚§ 29 erster Fall‘, obwohl Abs 3 nur im Einsatz nach lit a gilt. Dort ist jeder
    Ungehorsam ein schwerer Ungehorsam (§ 14, in Abs 1 genannt) mit höherem Rahmen, und die Wachverfehlung mit Gefahr sowie die
    Meldeverfehlung sind im Einsatz begangen (zweiter Fall, ebenfalls in Abs 1). Das Modell behandelt diese Eingaben nach Abs 1 und 2
    (`tatsaechlich`, Lesart; § 38 Abs 5 lässt die niedrigere Drohung ohnehin zurücktreten). Welchen Anwendungsbereich die Nennung in
    Abs 3 hat, sagt der Text nicht.
  * Treffen mehrere Absätze zu, nennt der Text keine Rangfolge. Das Modell nimmt den strengsten Rahmen (Lesart).

## Nicht modelliert

* **Konkurrenz innerhalb des Gesetzes** (Abs 5 zweiter Halbsatz) ist nur beschrieben: Wo § 38 anzuwenden ist, gilt keine andere
  Strafbestimmung dieses Gesetzes daneben.
* **§ 2 Z 2 MilStG** (Bereitstellung und Anmarsch) und der Begriff des § 2 Abs 1 lit a WG sind Eingaben (`lage`).
-/

-- Modultabelle: § 38 MilStG (besondere Dienstpflichtverletzung im Einsatz, Abs 1 bis 6) | `abs2z2_jeder_einsatz`, `abs2z2_braucht_beides`

namespace AustrianLawLean.MilStG.Einsatz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.MilStG.Rahmen

/-- Art des Einsatzes bei der Tat. -/
inductive Lage where
  | keinEinsatz
  /-- Einsatz nach § 2 Abs 1 lit a WG. -/
  | litA
  | andererEinsatz
  deriving DecidableEq, Repr

/-- Die Taten, die § 38 nennt, und jene, die er nicht nennt (`sonstige`). `f1`, `f2`: erster, zweiter Fall. -/
inductive Delikt where
  | p7a1 | p7a23 | p8f1 | p8f2 | p9a1 | p10a1f1 | p10a1f2 | p10a2 | p10a3f1 | p10a3f2 | p11a1 | p11a2 | p11a3f1 | p11a3f2
  | p12 | p13 | p14 | p16 | p19 | p21 | p22 | p23 | p24a1 | p24a2f1 | p24a2f2 | p25 | p26a1 | p27f1 | p27f2 | p29f1 | p29f2 | p30
  | p31 | p32 | p33 | p34 | p35 | p36 | p37 | sonstige
  deriving DecidableEq, Repr

/-- Welcher Absatz die Tat nennt. -/
inductive Gruppe where
  | abs1
  | abs3
  | abs4
  | keine
  deriving DecidableEq, Repr

/-- Zuordnung der Taten zu den Aufzählungen der Abs 1, 3 und 4. -/
def gruppe : Delikt → Gruppe
  | .p9a1 | .p10a2 | .p10a3f2 | .p11a2 | .p11a3f2 | .p14 | .p16 | .p19 | .p21 | .p24a2f2 | .p29f2 | .p31 => .abs1
  | .p7a23 | .p8f2 | .p10a1f2 | .p11a1 | .p12 | .p13 | .p22 | .p24a1 | .p24a2f1 | .p25 | .p26a1 | .p27f2 | .p29f1 | .p30
  | .p32 | .p33 | .p34 | .p35 | .p36 => .abs3
  | .p7a1 | .p8f1 | .p10a1f1 | .p10a3f1 | .p11a3f1 | .p23 | .p27f1 | .p37 => .abs4
  | .sonstige => .keine

/-- Die Tat, die tatsächlich begangen ist: In einem Einsatz nach § 2 Abs 1 lit a WG ist jeder Ungehorsam nach § 12 ein schwerer
    Ungehorsam (§ 14), und die Wachverfehlung mit Gefahr sowie die Meldeverfehlung sind dort die im Einsatz begangenen (§ 24 Abs 2 und
    § 29, zweiter Fall). -/
def tatsaechlich (lage : Lage) (d : Delikt) : Delikt :=
  if lage = .litA then
    match d with
    | .p12 => .p14
    | .p24a2f1 => .p24a2f2
    | .p29f1 => .p29f2
    | d => d
  else d

/-- Taten, zu deren Tatbestand die Gefahr des § 38 Abs 1 Z 1 schon gehört (§§ 13, 24 Abs 2, 25, 27 zweiter Fall, 29, 32): Ist die
    Bestimmung erfüllt, liegt die Folge vor. -/
def gefahrImTatbestand : Delikt → Bool
  | .p13 | .p24a2f1 | .p24a2f2 | .p25 | .p27f2 | .p29f1 | .p29f2 | .p32 => true
  | _ => false

/-- Taten, die nur ein Soldat durch Verletzung einer Dienstpflicht begehen kann. Bei den übrigen (vor allem §§ 7 bis 11, die
    auch vor Dienstantritt begangen werden können, §§ 26, 27 und 37) bleibt die Verletzung eine Eingabe. -/
def pflichtImTatbestand : Delikt → Bool
  | .p12 | .p13 | .p14 | .p16 | .p19 | .p21 | .p22 | .p23 | .p24a1 | .p24a2f1 | .p24a2f2 | .p25 | .p29f1 | .p29f2 | .p30
  | .p31 | .p32 | .p33 | .p34 | .p35 | .p36 => true
  | _ => false

/-- § 38 Abs 6: Dem verwerflichen Beweggrund steht Furcht vor persönlicher Gefahr gleich, wenn die soldatischen Pflichten verlangen,
    sich ihr auszusetzen.

@key 10005361/p38/abs6 -/
def verwerflich (beweggrundVerwerflich : Wertung) (ausFurcht : Bool) (pflichtSichAuszusetzen : Wertung) : Wertung :=
  oder beweggrundVerwerflich (und (ofBool ausFurcht) pflichtSichAuszusetzen)

example : verwerflich .nein true .ja = .ja := by decide
example : verwerflich .nein false .ja = .nein := by decide
example : verwerflich .nein true .offen = .offen := by decide

/-- Der strengste zutreffende Rahmen der Abs 1 bis 4 bei festen Antworten: `v` verwerflicher Beweggrund, `f` eine der Folgen des Abs 1
    (Gefahr oder erhebliche Beeinträchtigung), `pflicht` Verletzung einer Dienstpflicht. -/
def rahmenEntschieden (lage : Lage) (d : Delikt) (v f pflicht : Bool) : Rahmen :=
  if lage = .litA ∧ gruppe d = .abs1 ∧ f then .vonBis 12 120
  else if (lage = .litA ∧ gruppe d = .abs1 ∧ v) ∨ (lage ≠ .keinEinsatz ∧ pflicht ∧ v ∧ f) then .vonBis 12 60
  else if lage = .litA ∧ gruppe d = .abs3 ∧ (v ∨ f) then .bisZu 36
  else if lage = .litA ∧ gruppe d = .abs4 ∧ (v ∨ f) then .bisZu 12
  else .keinTatbestand

/-- Ergebnis über die offenen Wertungen: Ist es für jede Auflösung gleich, gilt es, sonst `offen`. -/
def ueber (w : Wertung) (g : Bool → Rahmen) : Rahmen :=
  match w with
  | .ja => g true
  | .nein => g false
  | .offen => if g true = g false then g true else .offen

/-- § 38. `lage`, `delikt` (die Bestimmung, deren Tatbestand erfüllt ist), `beweggrund` (nach `verwerflich`), `folge` (Gefahr für Leben,
    Gesundheit, körperliche Sicherheit oder eines erheblichen Nachteils, oder erhebliche Beeinträchtigung der Ordnung oder persönlichen
    Einsatzbereitschaft der Truppe), `pflichtverletzt` (Dienstpflicht im Einsatz verletzt), `strengerAnderswo` (Abs 5), `unter21`.
    `keinTatbestand`: § 38 greift nicht, die Grundbestimmung bleibt.

@key 10005361/p38/abs1
@key 10005361/p38/abs2
@key 10005361/p38/abs3
@key 10005361/p38/abs4
@key 10005361/p38/abs5 -/
def einsatzRahmen (tat : Datum) (lage : Lage) (delikt : Delikt) (beweggrund folge : Wertung) (pflichtverletzt : Bool)
    (strengerAnderswo : Wertung) (unter21 : Bool) : Rahmen :=
  if Datum.lt tat geltungsbeginn1998 then .offen
  else
    let r := ueber beweggrund (fun v => ueber (oder (ofBool (gefahrImTatbestand delikt)) folge) (fun f =>
      rahmenEntschieden lage (tatsaechlich lage delikt) v f (pflichtImTatbestand delikt || pflichtverletzt)))
    if r = .keinTatbestand then .keinTatbestand
    else if r = .offen then .offen
    else entscheide false .ja strengerAnderswo unter21 r

/-- Ohne Einsatz greift § 38 nie. -/
theorem ohne_einsatz (tat : Datum) (h : Datum.lt tat geltungsbeginn1998 = false) (d : Delikt) (v f s : Wertung) (p u : Bool) :
    einsatzRahmen tat .keinEinsatz d v f p s u = .keinTatbestand := by
  have hr : ∀ a b c, rahmenEntschieden .keinEinsatz (tatsaechlich .keinEinsatz d) a b c = .keinTatbestand := by
    intro a b c; simp [rahmenEntschieden]
  have hu : ∀ w a, ueber w (fun f => rahmenEntschieden .keinEinsatz (tatsaechlich .keinEinsatz d) a f (pflichtImTatbestand d || p)) = .keinTatbestand := by
    intro w a; cases w <;> simp [ueber, hr]
  cases v <;> simp only [einsatzRahmen, ueber.eq_1, ueber.eq_2, ueber.eq_3, hu] <;> simp [h]

/-- Abs 2 Z 2 gilt in jedem Einsatz, auch für eine Tat, die § 38 nicht aufzählt. -/
theorem abs2z2_jeder_einsatz :
    einsatzRahmen ⟨2026, 3, 1⟩ .andererEinsatz .sonstige .ja .ja true .nein false = .vonBis 12 60 ∧
      einsatzRahmen ⟨2026, 3, 1⟩ .andererEinsatz .sonstige .ja .ja false .nein false = .keinTatbestand := by decide

/-- Gehören Gefahr und Pflichtverletzung zum Tatbestand, kommt es auf die Eingaben dazu nicht an. -/
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p24a2f2 .nein .nein false .nein false = .vonBis 12 120 ∧
    einsatzRahmen ⟨2026, 3, 1⟩ .andererEinsatz .p14 .ja .ja false .nein false = .vonBis 12 60 := by decide

/-- Abs 2 Z 2 braucht den Beweggrund **und** eine Folge. -/
theorem abs2z2_braucht_beides :
    einsatzRahmen ⟨2026, 3, 1⟩ .andererEinsatz .sonstige .ja .nein true .nein false = .keinTatbestand ∧
      einsatzRahmen ⟨2026, 3, 1⟩ .andererEinsatz .sonstige .nein .ja true .nein false = .keinTatbestand := by decide

example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p14 .nein .ja false .nein false = .vonBis 12 120 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p14 .ja .nein false .nein false = .vonBis 12 60 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p14 .nein .nein false .nein false = .keinTatbestand := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p14 .offen .ja false .nein false = .vonBis 12 120 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p14 .ja .offen false .nein false = .offen := by decide
/-- Ein Ungehorsam im Einsatz zur Landesverteidigung ist schwerer Ungehorsam: mit Folge gilt Abs 1, mit Beweggrund Abs 2 Z 1. -/
theorem ungehorsam_im_einsatz_ist_schwer (tat : Datum) (v f s : Wertung) (p u : Bool) :
    einsatzRahmen tat .litA .p12 v f p s u = einsatzRahmen tat .litA .p14 v f p s u := rfl

example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p12 .nein .ja false .nein false = .vonBis 12 120 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p12 .ja .nein false .nein false = .vonBis 12 60 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p35 .ja .nein false .nein false = .bisZu 36 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p35 .nein .ja false .nein false = .bisZu 36 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p37 .ja .nein false .nein false = .bisZu 12 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p37 .nein .nein false .nein false = .keinTatbestand := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p35 .ja .ja true .nein false = .vonBis 12 60 := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p14 .nein .ja false .ja false = .verdraengt := by decide
example : einsatzRahmen ⟨2026, 3, 1⟩ .litA .p14 .nein .ja false .nein true = .offen := by decide
example : einsatzRahmen ⟨1997, 3, 1⟩ .litA .p14 .nein .ja false .nein false = .offen := by decide

end AustrianLawLean.MilStG.Einsatz
