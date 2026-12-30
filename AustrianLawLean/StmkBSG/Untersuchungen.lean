import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Eignungs- und Folgeuntersuchungen (§§ 42, 43, 45 Abs 4 und 5, 46 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000224, in Kraft am 31. Dezember 2026 (Abruf am 30. Dezember 2026).
Dokumentnummern: § 42 `LST40003628`, § 43 `LST40003629`, § 45 `LST40003631`, § 46 `LST40003632`; alle seit 1. Mai 2000, das RIS
führt keine Vorfassung.

Zitate:
* **§ 42 Abs 1**: „vor Aufnahme der Tätigkeit eine solche Untersuchung durchgeführt wurde (Eignungsuntersuchung) und“ und „bei
  Fortdauer der Tätigkeit solche Untersuchungen in regelmäßigen Zeitabständen durchgeführt werden (Folgeuntersuchungen).“
* **§ 43 Abs 1**: „Bedienstete dürfen mit Tätigkeiten, die mit gesundheitsgefährdender Lärmeinwirkung verbunden sind, beschäftigt
  werden, wenn vor Aufnahme der Tätigkeit eine arbeitsmedizinische Untersuchung der Hörfähigkeit durchgeführt wurde.“
* **§ 45 Abs 4**: „Bei Feststellung der gesundheitlichen Nichteignung darf der Bedienstete mit den gesundheitsschädigenden
  Tätigkeiten nicht mehr beschäftigt werden. Das Beschäftigungsverbot entfällt, wenn auf Grund einer Folgeuntersuchung die
  gesundheitliche Eignung für die betreffende Tätigkeit wieder festgestellt wird.“
* **§ 45 Abs 5**: „Die Kosten von Eignungs- und Folgeuntersuchungen sind vom Dienstgeber zu tragen. Die Kosten von sonstigen
  besonderen Untersuchungen hat der Dienstgeber zu tragen, soweit sie nicht auf Kosten eines Versicherungsträgers erfolgen.“
* **§ 46 Abs 2**: „Die für Eignungs- und Folgeuntersuchungen, wiederkehrende Untersuchungen der Hörfähigkeit sowie sonstige
  besondere Untersuchungen erforderliche Zeit gilt als Dienstzeit.“

## Geltungsbeginn

§ 66 Abs 1: 1. Mai 2000; für einen früheren Tag gibt `beschaeftigung` `none`.

Lesarten:
* ‚dürfen … beschäftigt werden, wenn‘ (§ 43) und ‚nur verwendet werden, wenn‘ (§ 42) nennen notwendige Bedingungen; sind sie erfüllt,
  sagt das Modell nur, dass diese Sätze nicht entgegenstehen (`nichtGehindert`), nicht, dass die Beschäftigung erlaubt ist.
* Welche Tätigkeiten die Untersuchung verlangen (§ 42 Abs 1 und 2, Verordnung nach § 61 Z 5), ist Eingabe.
* Die Bediensteten fallen unter das Gesetz (`Geltungsbereich.erfasst`).

## Befunde

* **Die festgestellte Nichteignung wirkt bis zur neuen Feststellung der Eignung,** nicht bloß bis zum nächsten Termin.
* **Kosten:** Eignungs- und Folgeuntersuchungen zahlt der Dienstgeber; bei sonstigen besonderen Untersuchungen nur, soweit kein
  Versicherungsträger zahlt.

## Nicht modelliert

* Die Zeitabstände der Folgeuntersuchungen (Verordnung), § 43 Abs 2, § 44 (Untersuchungen auf eigenen Wunsch), § 45 Abs 1 bis 3
  (ermächtigte Ärzte, Befund), § 46 Abs 1, 3 bis 5 und 7.
-/

-- Modultabelle: §§ 42, 43 Abs 1, 45 Abs 4 und 5, 46 Abs 2 Stmk BSG (Untersuchungen, Beschäftigungsverbot, Kosten) | `beschaeftigung`, `dienstgeberTraegtKosten`

namespace AustrianLawLean.StmkBSG.Untersuchungen

open AustrianLawLean.Grundlagen

/-- Die Tätigkeit nach ihrer Untersuchungspflicht. -/
inductive Taetigkeit where
  /-- § 42 Abs 1 oder 2: Eignungs- und Folgeuntersuchungen. -/
  | eignungspflichtig
  /-- § 43 Abs 1: gesundheitsgefährdende Lärmeinwirkung (Untersuchung der Hörfähigkeit). -/
  | laerm
  /-- Eine andere Tätigkeit. -/
  | andere
  deriving DecidableEq, Repr

/-- Ausgang: verboten oder aus diesen Sätzen nicht gehindert. -/
inductive Beschaeftigung where
  /-- § 42 Abs 1, § 43 Abs 1: die Untersuchung vor Aufnahme oder die Folgeuntersuchung fehlt. -/
  | untersuchungFehlt
  /-- § 45 Abs 4: Nichteignung festgestellt und noch nicht aufgehoben. -/
  | nichtGeeignet
  /-- Diese Sätze stehen nicht entgegen. -/
  | nichtGehindert
  deriving DecidableEq, Repr

/-- Darf mit der Tätigkeit beschäftigt werden? `vorAufnahme`: Untersuchung vor Aufnahme durchgeführt; `folgeFaellig`: eine
Folgeuntersuchung nach § 42 Abs 1 Z 2 ist fällig und nicht durchgeführt; `nichtGeeignet`: die letzte Beurteilung lautet auf
Nichteignung (eine spätere Feststellung der Eignung nach einer Folgeuntersuchung hebt sie auf).

@key 20000224/p42
@key 20000224/p43/abs1
@key 20000224/p45/abs4 -/
def beschaeftigung (stichtag : Datum) (t : Taetigkeit) (vorAufnahme folgeFaellig nichtGeeignet : Bool) : Option Beschaeftigung :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else match t with
    | .andere => some .nichtGehindert
    | .eignungspflichtig =>
      if nichtGeeignet then some .nichtGeeignet
      else if !vorAufnahme || folgeFaellig then some .untersuchungFehlt
      else some .nichtGehindert
    | .laerm =>
      if nichtGeeignet then some .nichtGeeignet
      else if !vorAufnahme then some .untersuchungFehlt
      else some .nichtGehindert

example : beschaeftigung ⟨2027, 2, 1⟩ .eignungspflichtig true false false = some .nichtGehindert
    ∧ beschaeftigung ⟨2027, 2, 1⟩ .eignungspflichtig false false false = some .untersuchungFehlt
    ∧ beschaeftigung ⟨2027, 2, 1⟩ .eignungspflichtig true true false = some .untersuchungFehlt
    ∧ beschaeftigung ⟨2027, 2, 1⟩ .eignungspflichtig true false true = some .nichtGeeignet := by
  decide

example : beschaeftigung ⟨2027, 2, 1⟩ .laerm true true false = some .nichtGehindert
    ∧ beschaeftigung ⟨2027, 2, 1⟩ .laerm false false false = some .untersuchungFehlt
    ∧ beschaeftigung ⟨2027, 2, 1⟩ .laerm true false true = some .nichtGeeignet
    ∧ beschaeftigung ⟨2027, 2, 1⟩ .andere false true true = some .nichtGehindert
    ∧ beschaeftigung ⟨1999, 2, 1⟩ .laerm true false false = none := by
  decide

/-- Die Art der Untersuchung für die Kostenfrage. -/
inductive Art where
  | eignungOderFolge
  | sonstigeBesondere
  deriving DecidableEq, Repr

/-- § 45 Abs 5: Trägt der Dienstgeber die Kosten? Bei sonstigen besonderen Untersuchungen `nein`, soweit ein Versicherungsträger
die Kosten trägt (`versicherungTraegt`; bei teilweiser Deckung gilt das nur für diesen Teil).

@key 20000224/p45/abs5 -/
def dienstgeberTraegtKosten (a : Art) (versicherungTraegt : Bool) : Bool :=
  match a with
  | .eignungOderFolge => true
  | .sonstigeBesondere => !versicherungTraegt

example : dienstgeberTraegtKosten .eignungOderFolge true = true ∧ dienstgeberTraegtKosten .sonstigeBesondere false = true
    ∧ dienstgeberTraegtKosten .sonstigeBesondere true = false := by
  decide

end AustrianLawLean.StmkBSG.Untersuchungen
