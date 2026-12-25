import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bausparkassengesetz: Strafbestimmung (§ 15 BSpG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Bausparkassengesetz, BGBl. Nr. 532/1993, Gesetzesnummer 10004829).
§ 15 BSpG (`NOR40195146`, in Kraft seit 3. Jänner 2018). § 22 Abs 1 und § 1 Abs 2 VStG (`NOR40147707`, `NOR40147705`).

Zitate:
* **§ 15 BSpG:** „Wer zum Nachteil eines Bausparers oder mehrerer Bausparer zwecks Bevorzugung anderer Bausparer bei der
  Zuteilung von Bauspardarlehen vom Geschäftsplan oder von den Allgemeinen Bedingungen für das Bauspargeschäft abweicht,
  begeht eine Verwaltungsübertretung und ist von der FMA mit einer Geldstrafe bis zu 60 000 Euro zu bestrafen.“
* **§ 1 Abs 2 VStG:** „Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn, dass das zur Zeit der
  Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger wäre.“
* **§ 22 Abs 1 VStG:** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur
  dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Frühere Fassungen

| Tattag | Höchststrafe | Fassung |
|---|---|---|
| 1. 1. 1994 bis 31. 3. 2002 | 300 000 S | `NOR12052583` (Behörde) |
| 1. 4. 2002 bis 30. 3. 2006 | 20 000 Euro | `NOR40020809` |
| 31. 3. 2006 bis 30. 4. 2012 | 30 000 Euro | `NOR40076180` |
| 1. 5. 2012 bis 2. 1. 2018 | 60 000 Euro | `NOR40137911` |
| ab 3. 1. 2018 | 60 000 Euro | `NOR40195146` |

Bis 2. Jänner 2018 enthielt § 15 selbst den Vorbehalt „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der
Gerichte fallenden strafbaren Handlung bildet“; seither steht er nicht mehr dort, es gilt § 22 Abs 1 VStG (soweit die
Verwaltungsvorschrift nichts anderes bestimmt, was § 15 nicht tut). Die Daten der Tabelle sind die Fassungsgrenzen des RIS
(Abfragen mit Stichtag am 25. 12. 2026).

## Wie das Modell liest

* **Tattag:** `hoechststrafe` gibt die Höchststrafe nach dem Recht zur Zeit der Tat (§ 1 Abs 2 VStG, erster Halbsatz). Ob das zur
  Zeit der Entscheidung geltende Recht in seiner Gesamtauswirkung günstiger wäre, ist nicht modelliert.
* **Vor dem 1. Jänner 1994** (Inkrafttreten, § 18 Abs 1 BSpG) gibt es die Strafdrohung nicht (`none`).
* **Tatbestand:** Abweichung vom Geschäftsplan oder von den Allgemeinen Bedingungen bei der Zuteilung sind Tatsachen; ob sie
  zum Nachteil eines Bausparers und zwecks Bevorzugung anderer erfolgt, ist je eine Wertung.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 1994 (§ 18 Abs 1); die geltende Fassung des § 15 seit 3. Jänner 2018 (§ 18 Abs 1h,
BGBl. I Nr. 107/2017). Ältere Taten rechnet `hoechststrafe` nach der Tabelle oben. Gelesen: §§ 16 und 18 BSpG (keine
Übergangsregel zu § 15).

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BSpG §15"` bei Justiz, VwGH und VfGH: je 0 Treffer.

## Befunde

* **Seit April 2002 wurde die Höchststrafe zweimal erhöht** (`hoechststrafe_monoton_euro`): 2006 und 2012; seither ist sie nie
  gesunken. 2002 lag die Euro-Grenze (20 000) etwas unter den bisherigen 300 000 S.
* **Seit 2018 steht die Gerichtsklausel nicht mehr in § 15** (`gerichtlich_strafbar_nie`): Das Ergebnis bleibt gleich, weil
  § 22 Abs 1 VStG dieselbe Folge anordnet.

## Nicht modelliert

* Verjährung: für Verwaltungsübertretungen nach dem BSpG gilt nach der am 25. Dezember 2026 geltenden Fassung des § 22 Abs 7 FMABG
  (das BSpG nennt § 2 Abs 1 Z 3 FMABG) für die Verfolgung eine Frist von 18 Monaten anstelle des einen Jahres des § 31 Abs 1
  VStG; die Strafbarkeit erlischt nach § 31 Abs 2 VStG nach drei Jahren. Seit wann die Regel des FMABG gilt, ist nicht geprüft.
* Strafbemessung (§ 19 VStG), Verschulden (§ 5 VStG), Haftung des Unternehmens und das Verfahren vor
  der FMA.
* Das Günstigkeitsprinzip (§ 1 Abs 2 VStG): Ein späteres, in seiner Gesamtauswirkung günstigeres Recht wird nicht gesucht.
* Die gerichtlich strafbaren Tatbestände selbst: Ob die Tat einen bildet, ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 BSpG samt früheren Fassungen | `hoechststrafe_grenzen`, `gerichtlich_strafbar_nie`

set_option autoImplicit false

namespace AustrianLawLean.BSpG.Strafe

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

/-- Höchststrafe: in Schilling (bis März 2002) oder in Euro. -/
inductive Hoechststrafe where
  /-- Bis zu so vielen Schilling. -/
  | schilling (betrag : Nat)
  /-- Bis zu so vielen Euro. -/
  | euro (betrag : Nat)
  deriving DecidableEq, Repr

/-- § 15 BSpG in der am Tattag (`stichtag`) geltenden Fassung: die Höchststrafe. `none`: vor dem 1. Jänner 1994 bestand die Strafdrohung nicht.

    @key 10004829/p15

    @key 10005770/p1/abs1
    @nicht-modelliert 10005770/p1/abs2: ein späteres, in seiner Gesamtauswirkung günstigeres Recht wird nicht gesucht. -/
def hoechststrafe (stichtag : Datum) : Option Hoechststrafe :=
  if Datum.lt stichtag ⟨1994, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2002, 4, 1⟩ then some (.schilling 300000)
  else if Datum.lt stichtag ⟨2006, 3, 31⟩ then some (.euro 20000)
  else if Datum.lt stichtag ⟨2012, 5, 1⟩ then some (.euro 30000)
  else some (.euro 60000)

/-- Die Fassungsgrenzen beidseitig. -/
theorem hoechststrafe_grenzen :
    hoechststrafe ⟨1993, 12, 31⟩ = none ∧
    hoechststrafe ⟨1994, 1, 1⟩ = some (.schilling 300000) ∧
    hoechststrafe ⟨2002, 3, 31⟩ = some (.schilling 300000) ∧
    hoechststrafe ⟨2002, 4, 1⟩ = some (.euro 20000) ∧
    hoechststrafe ⟨2006, 3, 30⟩ = some (.euro 20000) ∧
    hoechststrafe ⟨2006, 3, 31⟩ = some (.euro 30000) ∧
    hoechststrafe ⟨2012, 4, 30⟩ = some (.euro 30000) ∧
    hoechststrafe ⟨2012, 5, 1⟩ = some (.euro 60000) ∧
    hoechststrafe ⟨2018, 1, 3⟩ = some (.euro 60000) := by decide

example : hoechststrafe ⟨2026, 12, 25⟩ = some (.euro 60000) := by decide

/-- Die Höchststrafe in Euro eines Tattags; `0`, wo es keine Euro-Strafdrohung gibt (nur für den Vergleich `hoechststrafe_monoton_euro`). -/
def euroBetrag (tat : Datum) : Nat :=
  match hoechststrafe tat with
  | some (.euro n) => n
  | _ => 0

/-- Ab dem 1. April 2002 ist die Höchststrafe monoton: Wer später handelt, hat keine niedrigere Drohung. Die Aussage setzt
    nur voraus, dass die frühere Tat in die Euro-Zeit fällt und nicht nach der späteren liegt. -/
theorem hoechststrafe_monoton_euro (a b : Datum) (ha : Datum.lt a ⟨2002, 4, 1⟩ = false)
    (hab : Datum.le a b = true) : euroBetrag a ≤ euroBetrag b := by
  have mono : ∀ c : Datum, Datum.lt a c = false → Datum.lt b c = false := by
    intro c h
    simp only [Datum.lt, Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_imp, Bool.or_eq_true,
      Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq, decide_eq_false_iff_not] at h hab ⊢
    omega
  have h1994 : Datum.lt a ⟨1994, 1, 1⟩ = false := by
    simp only [Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_imp, beq_iff_eq, decide_eq_false_iff_not] at ha ⊢
    omega
  have h1994b := mono _ h1994
  have h2002b := mono _ ha
  unfold euroBetrag hoechststrafe
  by_cases h06 : Datum.lt a ⟨2006, 3, 31⟩ = true
  · by_cases hb06 : Datum.lt b ⟨2006, 3, 31⟩ = true
    · simp [h1994, ha, h06, h1994b, h2002b, hb06]
    · by_cases hb12 : Datum.lt b ⟨2012, 5, 1⟩ = true
      · simp [h1994, ha, h06, h1994b, h2002b, hb06, hb12]
      · simp [h1994, ha, h06, h1994b, h2002b, hb06, hb12]
  · have h06' : Datum.lt a ⟨2006, 3, 31⟩ = false := by simpa using h06
    have hb06 := mono _ h06'
    by_cases h12 : Datum.lt a ⟨2012, 5, 1⟩ = true
    · by_cases hb12 : Datum.lt b ⟨2012, 5, 1⟩ = true
      · simp [h1994, ha, h06', h12, h1994b, h2002b, hb06, hb12]
      · simp [h1994, ha, h06', h12, h1994b, h2002b, hb06, hb12]
    · have h12' : Datum.lt a ⟨2012, 5, 1⟩ = false := by simpa using h12
      have hb12 := mono _ h12'
      simp [h1994, ha, h06', h12', h1994b, h2002b, hb06, hb12]

example : euroBetrag ⟨2005, 1, 1⟩ ≤ euroBetrag ⟨2013, 1, 1⟩ :=
  hoechststrafe_monoton_euro _ _ (by decide) (by decide)

/-- Die Tatumstände nach § 15: Tatsachen und zwei Wertungen. -/
structure Tat where
  /-- Die Abweichung betrifft die Zuteilung von Bauspardarlehen (Tatsache). -/
  beiZuteilung : Bool
  /-- Abgewichen wird vom Geschäftsplan oder von den Allgemeinen Bedingungen (Tatsache). -/
  abweichung : Bool
  /-- „zum Nachteil eines Bausparers oder mehrerer Bausparer“. -/
  zumNachteil : Wertung
  /-- „zwecks Bevorzugung anderer Bausparer“. -/
  zurBevorzugung : Wertung
  /-- Die Tat bildet den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung. -/
  gerichtlichStrafbar : Wertung
  deriving DecidableEq, Repr

/-- § 15 BSpG samt § 22 Abs 1 VStG: Ist die am `stichtag` begangene Tat als Verwaltungsübertretung strafbar (soweit
    Verschulden und Verjährung nicht entgegenstehen, die das Modell nicht prüft)? Die Tatumschreibung ist in allen Fassungen
    seit 1994 dieselbe. `none`: Tattag vor dem 1. Jänner 1994.

    @key 10004829/p15

    @key 10005770/p22/abs1
    @nicht-modelliert 10005770/p22/abs2: Zusammentreffen mehrerer Übertretungen, Teil der Strafbemessung. -/
def tatbestandsmaessig (stichtag : Datum) (t : Tat) : Option Wertung :=
  if Datum.lt stichtag ⟨1994, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (t.beiZuteilung && t.abweichung))
    (Wertung.und (Wertung.und t.zumNachteil t.zurBevorzugung) t.gerichtlichStrafbar.nicht))

/-- Musterfall: Zuteilung außerhalb der Reihenfolge der Bedingungen zugunsten eines Sparers. -/
def musterTat : Tat := ⟨true, true, .ja, .ja, .nein⟩

theorem muster_strafbar :
    tatbestandsmaessig ⟨2026, 12, 25⟩ musterTat = some .ja ∧ tatbestandsmaessig ⟨1993, 12, 31⟩ musterTat = none ∧
    tatbestandsmaessig ⟨1994, 1, 1⟩ musterTat = some .ja := by decide

/-- Ohne Bevorzugungszweck keine Übertretung, auch wenn der Nachteil feststeht. -/
theorem ohne_zweck_nein (s : Datum) (hs : Datum.lt s ⟨1994, 1, 1⟩ = false) (t : Tat) (h : t.zurBevorzugung = .nein) :
    tatbestandsmaessig s t = some .nein := by
  unfold tatbestandsmaessig
  rw [hs, h]
  cases t.beiZuteilung <;> cases t.abweichung <;> cases t.zumNachteil <;> cases t.gerichtlichStrafbar <;> decide

example : tatbestandsmaessig ⟨2026, 12, 25⟩ { musterTat with zurBevorzugung := .nein } = some .nein :=
  ohne_zweck_nein _ (by decide) _ rfl

/-- § 22 Abs 1 VStG: Ist die Tat gerichtlich strafbar, ist sie keine Verwaltungsübertretung, was immer sonst feststeht. -/
theorem gerichtlich_strafbar_nie (s : Datum) (hs : Datum.lt s ⟨1994, 1, 1⟩ = false) (t : Tat)
    (h : t.gerichtlichStrafbar = .ja) : tatbestandsmaessig s t = some .nein := by
  unfold tatbestandsmaessig
  rw [hs, h]
  cases t.beiZuteilung <;> cases t.abweichung <;> cases t.zumNachteil <;> cases t.zurBevorzugung <;> decide

example : tatbestandsmaessig ⟨2026, 12, 25⟩ { musterTat with gerichtlichStrafbar := .ja } = some .nein :=
  gerichtlich_strafbar_nie _ (by decide) _ rfl
example : tatbestandsmaessig ⟨2026, 12, 25⟩ { musterTat with zumNachteil := .offen } = some .offen := by decide
example : tatbestandsmaessig ⟨2026, 12, 25⟩ { musterTat with beiZuteilung := false, zumNachteil := .offen } = some .nein := by
  decide
example : tatbestandsmaessig ⟨2026, 12, 25⟩ { musterTat with abweichung := false } = some .nein := by decide

end AustrianLawLean.BSpG.Strafe
