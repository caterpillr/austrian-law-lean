import AustrianLawLean.Grundlagen.Datum

/-!
# FAGG: Verwaltungsstrafen (§ 19)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, Fern- und Auswärtsgeschäfte-Gesetz (FAGG, Gesetzesnummer `20008847`): § 19 (`NOR40279261`), § 20 (`NOR40279262`).

Zitate:
* **§ 19 Abs 1 FAGG:** „Sofern die Tat nicht den Tatbestand einer gerichtlich strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist, begeht ein Unternehmer eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 1 450 Euro zu bestrafen“.
* **§ 19 Abs 3 FAGG:** „… können Geldstrafen bis zu einer Höhe von 4 % des Jahresumsatzes des Unternehmers verhängt werden. … Sofern keine Informationen über den Jahresumsatz des Unternehmers verfügbar sind, können Geldstrafen bis zu zwei Millionen Euro verhängt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das Modul rechnet den Strafrahmen.

## Annahmen

* Die Tat selbst (etwa das Fehlen einer Angabe nach § 4) ist Eingabe; die Module zu den Pflichten rechnen, was geschuldet ist.
* Die Z 6a und 8 bis 10 gibt es nur für Verträge nach dem 30. September 2026 (§ 20 Abs 5), die Z 1a, 4a und 5a und den Abs 3 nur für Verträge ab dem 20. Juli 2022 (§ 20 Abs 4; in der Fassung davor, `NOR40192493`, fehlen sie).
* Bei Verfahren nach Art 21 der Verordnung (EU) 2017/2394 gilt der höhere Rahmen des Abs 3; ob es ein solches Verfahren ist, ist Eingabe. Wie sich Abs 3 zur Höchstgrenze des Abs 1 verhält, wird so gelesen, dass er sie ersetzt.

## Nicht modelliert

Die Strafbemessung (§ 19 Abs 2: Art, Schwere, Maßnahmen, Wiederholung, Vorteile, Sanktionen anderer Staaten) ist Ermessen. Welches andere Gesetz mit strengerer Strafe droht, ist Eingabe. Verwaltungsstrafverfahren (VStG) nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 FAGG: Verwaltungsstrafen gegen Unternehmer bis 1 450 Euro, grenzüberschreitend bis 4 % Umsatz | `fagg_hoechststrafe`, `fagg_strenger_andere`

set_option autoImplicit false

namespace AustrianLawLean.FAGG.Strafen

open Grundlagen (Datum)

/-- Die Tatbestände des § 19 Abs 1. -/
inductive Tat where
  /-- Z 1: falsche oder fehlende Angaben nach § 4 Abs 1. -/
  | z1
  /-- Z 1a: falsche oder fehlende Angaben nach § 4a. -/
  | z1a
  /-- Z 2: Verstoß gegen die Art der Informationserteilung (§ 5 Abs 1, § 6 Abs 2, § 7 Abs 1 und 2). -/
  | z2
  /-- Z 3: keine Vertragsausfertigung oder -bestätigung (§ 5 Abs 2, § 7 Abs 3). -/
  | z3
  /-- Z 4: Informationspflichten beim elektronischen Vertrag (§ 8 Abs 1 und 3). -/
  | z4
  /-- Z 4a: Zahlungspflicht nicht richtig angezeigt (§ 8 Abs 2). -/
  | z4a
  /-- Z 5: Anruf ohne Offenlegung (§ 9 Abs 1). -/
  | z5
  /-- Z 5a: keine Aufforderung zum Verlangen (§ 10). -/
  | z5a
  /-- Z 6: keine Eingangsbestätigung (§ 13 Abs 2). -/
  | z6
  /-- Z 6a: keine Rücktrittsfunktion (§ 13a). -/
  | z6a
  /-- Z 7: Erstattungspflicht verletzt (§ 14 Abs 1). -/
  | z7
  /-- Z 8: Angaben bei Finanzdienstleistungen (§ 18a Abs 1). -/
  | z8
  /-- Z 9: keine Erinnerung an das Rücktrittsrecht (§ 18a Abs 4). -/
  | z9
  /-- Z 10: keine Erläuterungen (§ 18d). -/
  | z10
  deriving DecidableEq, Repr

/-- § 20 Abs 2, 4 und 5: Gab es den Tatbestand für einen Vertrag dieses Datums? Z 1a, 4a und 5a erst ab 20. Juli 2022, Z 6a, 8, 9 und 10 erst ab 1. Oktober 2026, die übrigen seit 13. Juni 2014. -/
def besteht (t : Tat) (vertrag : Datum) : Bool :=
  match t with
  | .z6a | .z8 | .z9 | .z10 => !vertrag.lt ⟨2026, 10, 1⟩
  | .z1a | .z4a | .z5a => !vertrag.lt ⟨2022, 7, 20⟩
  | _ => !vertrag.lt ⟨2014, 6, 13⟩

/-- § 19 Abs 1: Höchststrafe in Cent nach diesem Gesetz (`none`: nicht nach § 19 strafbar). Nur Unternehmer; nicht bei gerichtlich strafbarer Tat oder strengerer Strafe nach anderer Vorschrift.
    * @key 20008847/p19/abs1/satz1
    * @key 20008847/p19/abs1/z1
    * @key 20008847/p19/abs1/z1a
    * @key 20008847/p19/abs1/z2
    * @key 20008847/p19/abs1/z3
    * @key 20008847/p19/abs1/z4
    * @key 20008847/p19/abs1/z4a
    * @key 20008847/p19/abs1/z5
    * @key 20008847/p19/abs1/z5a
    * @key 20008847/p19/abs1/z6
    * @key 20008847/p19/abs1/z6a
    * @key 20008847/p19/abs1/z7
    * @key 20008847/p19/abs1/z8
    * @key 20008847/p19/abs1/z9
    * @key 20008847/p19/abs1/z10 -/
def hoechststrafeCent (t : Tat) (vertrag : Datum) (unternehmer gerichtlichStrafbar strengerAnderswo : Bool) : Option Nat :=
  if unternehmer && !gerichtlichStrafbar && !strengerAnderswo && besteht t vertrag then some 145000 else none

/-- § 19 Abs 3: Rahmen im koordinierten Verfahren nach Art 21 VO (EU) 2017/2394: 4 % des Jahresumsatzes in den betroffenen Mitgliedstaaten, sonst 2 Millionen Euro. In Cent, 4 % als Bruch. Für Verträge ab 20. Juli 2022 (§ 20 Abs 4).
    * @key 20008847/p19/abs3/satz1
    * @key 20008847/p19/abs3/satz2
    * @key 20008847/p19/abs3/satz3 -/
def hoechststrafeUnionsverfahrenCent (jahresumsatzBetroffeneStaatenCent : Option Nat) : Rat :=
  match jahresumsatzBetroffeneStaatenCent with
  | some u => (u : Rat) * 4 / 100
  | none => 200000000

/-! @nicht-modelliert 20008847/p19/abs2/satz1: Ermessen bei der Strafbemessung.
    @nicht-modelliert 20008847/p19/abs2/z1: Ermessen bei der Strafbemessung.
    @nicht-modelliert 20008847/p19/abs2/z2: Ermessen bei der Strafbemessung.
    @nicht-modelliert 20008847/p19/abs2/z3: Ermessen bei der Strafbemessung.
    @nicht-modelliert 20008847/p19/abs2/z4: Ermessen bei der Strafbemessung.
    @nicht-modelliert 20008847/p19/abs2/z5: Ermessen bei der Strafbemessung. -/

/-- 1 450 Euro für jede Tat; die neuen Tatbestände erst ab dem 1. Oktober 2026. -/
theorem fagg_hoechststrafe :
    hoechststrafeCent .z1 ⟨2027, 1, 1⟩ true false false = some 145000 ∧ hoechststrafeCent .z7 ⟨2027, 1, 1⟩ true false false = some 145000 ∧
    hoechststrafeCent .z6a ⟨2026, 9, 30⟩ true false false = none ∧ hoechststrafeCent .z6a ⟨2026, 10, 1⟩ true false false = some 145000 ∧
    hoechststrafeCent .z8 ⟨2026, 9, 30⟩ true false false = none ∧ hoechststrafeCent .z9 ⟨2026, 9, 30⟩ true false false = none ∧
    hoechststrafeCent .z10 ⟨2026, 9, 30⟩ true false false = none ∧ hoechststrafeCent .z6 ⟨2026, 9, 30⟩ true false false = some 145000 ∧
    hoechststrafeUnionsverfahrenCent (some 10000000000) = 400000000 ∧ hoechststrafeUnionsverfahrenCent none = 200000000 := by
  decide +kernel

/-- § 20 Abs 2 und 4: Grenztage der älteren Tatbestände. -/
theorem fagg_strafe_grenztage :
    hoechststrafeCent .z1a ⟨2022, 7, 19⟩ true false false = none ∧ hoechststrafeCent .z1a ⟨2022, 7, 20⟩ true false false = some 145000 ∧
    hoechststrafeCent .z4a ⟨2022, 7, 19⟩ true false false = none ∧ hoechststrafeCent .z5a ⟨2022, 7, 19⟩ true false false = none ∧
    hoechststrafeCent .z1 ⟨2014, 6, 12⟩ true false false = none ∧ hoechststrafeCent .z1 ⟨2014, 6, 13⟩ true false false = some 145000 := by
  decide +kernel

/-- § 19 Abs 1: Nur Unternehmer, und nicht neben gerichtlicher oder strengerer Strafe. -/
theorem fagg_strenger_andere :
    hoechststrafeCent .z1 ⟨2027, 1, 1⟩ false false false = none ∧ hoechststrafeCent .z1 ⟨2027, 1, 1⟩ true true false = none ∧
    hoechststrafeCent .z1 ⟨2027, 1, 1⟩ true false true = none := by
  decide +kernel

/-! Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): alle gültigen Mutanten getötet. -/

end AustrianLawLean.FAGG.Strafen
