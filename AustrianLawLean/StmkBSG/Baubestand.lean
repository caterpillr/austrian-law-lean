import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Ausnahme für bauliche Veränderungen mit unverhältnismäßigen Kosten (§ 64 Abs 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000224, in Kraft am 31. Dezember 2026 (Abruf am 30. Dezember 2026).
Dokumentnummer: § 64 `LST40003651` (seit 1. Mai 2000, keine Vorfassung).

Zitate:
* **§ 64 Abs 1**: „Die §§ 17, 18, 21 Abs. 4 und 23 finden keine Anwendung, soweit ihre Einhaltung eine bauliche Veränderung
  erfordert, die einen unverhältnismäßigen Kostenaufwand mit sich bringen würde. In den Fällen der §§ 17 und 18 sind jedoch jene
  Maßnahmen zu treffen, die mit einem vertretbaren Kostenaufwand zu einer Verbesserung des Schutzes der Bediensteten führen.“
* **§ 64 Abs 2**: „Liegen Missstände vor, die das Leben oder die Gesundheit der Bediensteten offenbar gefährden, findet Abs. 1
  insoweit keine Anwendung, als dies zur Beseitigung dieser Missstände erforderlich ist.“
* **§ 64 Abs 3**: „Abs. 1 gilt nicht für Umbauten und Neubauten von Amtsgebäuden.“

## Geltungsbeginn

§ 66 Abs 1: 1. Mai 2000; für einen früheren Tag `none`.

Lesarten:
* „soweit“ bezieht sich auf den Teil der Anforderung, der die bauliche Veränderung verlangt; gerechnet wird für eine solche
  einzelne Anforderung.
* Die Bediensteten fallen unter das Gesetz (`Geltungsbereich.erfasst`).

## Befunde

* **Die Kostenausnahme hat zwei Grenzen:** Sie gilt nie für Umbauten und Neubauten von Amtsgebäuden, und sie weicht, soweit
  offenbar gefährdende Missstände zu beseitigen sind.
* **Bei §§ 17 und 18 bleibt auch in der Ausnahme eine Pflicht** zu Verbesserungen mit vertretbarem Aufwand.

## Nicht modelliert

* § 64 Abs 4 (Abweichungen und Anpassungsfristen in Verordnungen für Arbeitsstätten, die am 1. Jänner 1993 genutzt wurden).
* Der Inhalt der §§ 17, 18, 21 Abs 4 und 23.
-/

-- Modultabelle: § 64 Abs 1 bis 3 Stmk BSG (Kostenausnahme für bauliche Veränderungen) | `anwendung`, `neubau_immer_voll`

namespace AustrianLawLean.StmkBSG.Baubestand

open AustrianLawLean.Grundlagen

/-- Die in § 64 Abs 1 genannten Bestimmungen. -/
inductive Bestimmung where
  | p17 | p18 | p21abs4 | p23
  deriving DecidableEq, Repr

/-- Ausgang für eine Anforderung, deren Einhaltung eine bauliche Veränderung verlangt. -/
inductive Anwendung where
  /-- Die Anforderung ist einzuhalten. -/
  | voll
  /-- Mindestens so weit einzuhalten, wie die Beseitigung offenbar gefährdender Missstände es braucht (Abs 2). Ob darüber hinaus die Ausnahme
  greift, richtet sich nach Abs 1; greift sie, bleiben bei §§ 17 und 18 Verbesserungen mit vertretbarem Aufwand (Abs 1 Satz 2). -/
  | zurBeseitigung
  /-- Ausgenommen; bei §§ 17 und 18 bleiben Verbesserungen mit vertretbarem Aufwand. -/
  | ausgenommen (verbesserungspflicht : Bool)
  /-- Die Unverhältnismäßigkeit ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 64 Abs 1 bis 3. `unverhaeltnismaessig`: der Kostenaufwand der nötigen baulichen Veränderung; `umbauOderNeubau`: Umbau oder
Neubau eines Amtsgebäudes; `gefaehrdung`: die Anforderung ist zur Beseitigung eines offenbar gefährdenden Missstands erforderlich.

@key 20000224/p64/abs1
@key 20000224/p64/abs2
@key 20000224/p64/abs3
@nicht-modelliert 20000224/p64/abs4: Auftrag an den Verordnungsgeber.
-/
def anwendung (stichtag : Datum) (b : Bestimmung) (umbauOderNeubau : Bool) (gefaehrdung unverhaeltnismaessig : Wertung.Wertung) :
    Option Anwendung :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else if umbauOderNeubau then some .voll
  else match unverhaeltnismaessig with
    | .nein => some .voll
    | .ja => match gefaehrdung with
      | .ja => some .zurBeseitigung
      | .nein => some (.ausgenommen (b == .p17 || b == .p18))
      | .offen => some .offen
    | .offen => if gefaehrdung == .ja then some .zurBeseitigung else some .offen

example : anwendung ⟨2027, 2, 1⟩ .p17 false .nein .ja = some (.ausgenommen true)
    ∧ anwendung ⟨2027, 2, 1⟩ .p18 false .nein .ja = some (.ausgenommen true)
    ∧ anwendung ⟨2027, 2, 1⟩ .p23 false .nein .ja = some (.ausgenommen false)
    ∧ anwendung ⟨2027, 2, 1⟩ .p21abs4 false .nein .ja = some (.ausgenommen false) := by
  decide

example : anwendung ⟨2027, 2, 1⟩ .p23 false .ja .ja = some .zurBeseitigung
    ∧ anwendung ⟨2027, 2, 1⟩ .p23 false .ja .offen = some .zurBeseitigung
    ∧ anwendung ⟨2027, 2, 1⟩ .p23 false .offen .ja = some .offen
    ∧ anwendung ⟨2027, 2, 1⟩ .p23 false .nein .offen = some .offen
    ∧ anwendung ⟨2027, 2, 1⟩ .p23 false .nein .nein = some .voll
    ∧ anwendung ⟨1999, 2, 1⟩ .p23 false .nein .ja = none := by
  decide

/-- Ab dem 1. Mai 2000: Bei einem Umbau oder Neubau eines Amtsgebäudes gilt jede der vier Bestimmungen, wie hoch die Kosten auch sind. -/
theorem neubau_immer_voll (t : Datum) (h : Datum.lt t ⟨2000, 5, 1⟩ = false) (b : Bestimmung) (g w : Wertung.Wertung) :
    anwendung t b true g w = some .voll := by
  simp [anwendung, h]

example : anwendung ⟨2027, 2, 1⟩ .p17 true .nein .ja = some .voll := neubau_immer_voll _ (by decide) _ _ _

end AustrianLawLean.StmkBSG.Baubestand
