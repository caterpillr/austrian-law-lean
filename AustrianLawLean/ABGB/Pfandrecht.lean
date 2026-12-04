import AustrianLawLean.ABGB.Kauf

/-!
# Pfandrecht und Hypothek (ABGB §§ 440, 447, 448, 449, 451 Abs 1)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. § 447 (`NOR12018174`), § 448 (`NOR12018175`),
§ 449 (`NOR12018176`), § 451 (`NOR12018178`), § 440 (`NOR12018167`).

Zitate:
* **§ 447 ABGB:** „Das Pfandrecht ist das dingliche Recht, welches dem Gläubiger eingeräumt wird, aus
  einer Sache, wenn die Verbindlichkeit zur bestimmten Zeit nicht erfüllt wird, die Befriedigung zu
  erlangen.“
* **§ 448 ABGB:** „Als Pfand kann jede Sache dienen, die im Verkehre steht. Ist sie beweglich, so
  wird sie Handpfand, oder ein Pfand in enger Bedeutung genannt; ist sie unbeweglich, so heißt sie
  eine Hypothek oder ein Grundpfand.“
* **§ 449 ABGB:** „Das Pfandrecht bezieht sich zwar immer auf eine gültige Forderung, aber nicht jede
  Forderung gibt einen Titel zur Erwerbung des Pfandrechtes. Dieser gründet sich auf das Gesetz; auf
  einen richterlichen Ausspruch; auf einen Vertrag; oder den letzten Willen des Eigenthümers.“
* **§ 451 Abs 1 ABGB:** „Um das Pfandrecht wirklich zu erwerben, muß der mit einem Titel versehene
  Gläubiger, die verpfändete Sache, wenn sie beweglich ist, in Verwahrung nehmen; und, wenn sie
  unbeweglich ist, seine Forderung auf die zur Erwerbung des Eigenthumes liegender Güter
  vorgeschriebene Art einverleiben lassen. Der Titel allein gibt nur ein persönliches Recht zu der
  Sache, aber kein dingliches Recht auf die Sache.“
* **§ 440 ABGB:** „Hat der Eigenthümer eben dieselbe unbewegliche Sache zwey verschiedenen Personen
  überlassen; so fällt sie derjenigen zu, welche früher die Einverleibung angesucht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um.

## Befunde

* **Hypothek braucht Einverleibung (`hypothek_braucht_einverleibung`):** Die Bank, die mit der
  Hypothek einen Wohnungskauf finanziert, hat ohne Einverleibung ihres Pfandrechts nur ein
  persönliches Recht (`Pfandstand.nurPersoenlich`), auch bei gültigem Kreditvertrag und
  Pfandbestellungsvertrag (§ 451 Abs 1 Satz 2).
* **Ohne Forderung kein Pfandrecht (`ohne_forderung_kein_pfandrecht`):** § 449: Das Pfandrecht
  „bezieht sich zwar immer auf eine gültige Forderung“.
* **Zuerst angesucht, zuerst bedient (`frueher_angesucht_geht_vor`):** Bei zwei Einverleibungen
  derselben Sache entscheidet der frühere Antrag (§ 440). Der Rang der Pfandrechte im Grundbuch steht
  in `GBG.Rangordnung`.

## Nicht modelliert

Handpfand im Einzelnen (Verwahrung, symbolische Übergabe nach § 452), Pfandrecht an bücherlich nicht
eingetragenen Liegenschaften (§ 451 Abs 2), Verwertung (§§ 461 ff), Höchstbetragshypothek,
Sicherungsübereignung, Befriedigungsrang unter mehreren Pfandgläubigern, Löschung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Pfandrecht

open Kauf (Sachart)

/-- Titel zur Erwerbung des Pfandrechts (§ 449): Gesetz, richterlicher Ausspruch, Vertrag oder
    letzter Wille des Eigentümers. -/
inductive Titel where
  | gesetz
  | richterlicherAusspruch
  | vertrag
  | letzterWille
  deriving DecidableEq, Repr

/-- Bezeichnung des Pfandes nach der Art der Sache (§ 448). -/
inductive Pfandart where
  /-- Bewegliche Sache: Handpfand. -/
  | handpfand
  /-- Unbewegliche Sache: Hypothek oder Grundpfand. -/
  | hypothek
  deriving DecidableEq, Repr

/-- § 448: Handpfand bei beweglichen, Hypothek bei unbeweglichen Sachen. -/
def pfandart : Sachart → Pfandart
  | .beweglich => .handpfand
  | .unbeweglich => .hypothek

/-- § 448 Satz 1: Pfand kann jede Sache sein, die im Verkehr steht. -/
def verpfaendbar (imVerkehr : Bool) : Bool := imVerkehr

/-- Eine Pfandbestellung. -/
structure Pfandbestellung where
  /-- Art der Sache. -/
  sachart : Sachart
  /-- § 449: Es gibt eine gültige Forderung. -/
  gueltigeForderung : Bool
  /-- § 449: Ein Titel zur Erwerbung des Pfandrechts (`none`: keiner). -/
  titel : Option Titel
  /-- § 451 Abs 1: Der Gläubiger hat die bewegliche Sache in Verwahrung genommen bzw. die
      Forderung an der unbeweglichen Sache einverleiben lassen. -/
  modus : Bool
  /-- § 448: Die Sache steht im Verkehr. -/
  imVerkehr : Bool
  deriving DecidableEq, Repr

/-- Was der Gläubiger hat. -/
inductive Pfandstand where
  /-- Dingliches Pfandrecht (§ 447). -/
  | dinglich
  /-- Nur ein persönliches Recht: Titel ohne Modus (§ 451 Abs 1 Satz 2). -/
  | nurPersoenlich
  /-- Kein Pfandrecht und kein Titel dazu (gültige Forderung fehlt, Titel fehlt oder die Sache
      steht nicht im Verkehr). -/
  | keines
  deriving DecidableEq, Repr

/-- Pfandstand nach §§ 447 bis 451: gültige Forderung, Titel und Erwerbungsart ergeben das
    dingliche Recht; fehlt nur die Erwerbungsart, bleibt ein persönliches Recht. -/
def stand (p : Pfandbestellung) : Pfandstand :=
  if p.gueltigeForderung && p.titel.isSome && verpfaendbar p.imVerkehr then
    if p.modus then .dinglich else .nurPersoenlich
  else .keines

/-- Befund (§ 451 Abs 1): Eine Hypothek ohne Einverleibung ist nur ein persönliches Recht. -/
theorem hypothek_braucht_einverleibung (p : Pfandbestellung) (hs : p.sachart = .unbeweglich)
    (hf : p.gueltigeForderung = true) (ht : p.titel.isSome = true) (hv : p.imVerkehr = true)
    (hm : p.modus = false) : stand p = .nurPersoenlich ∧ pfandart p.sachart = .hypothek := by
  simp [stand, verpfaendbar, hf, ht, hv, hm, hs, pfandart]

/-- Befund (§ 449): Ohne gültige Forderung gibt es nie ein Pfandrecht. -/
theorem ohne_forderung_kein_pfandrecht (p : Pfandbestellung) (h : p.gueltigeForderung = false) :
    stand p = .keines := by
  simp [stand, h]

/-- § 440: Wer die Einverleibung früher angesucht hat, erhält die Sache (Zeitpunkt der Eingabe als
    Zahl). `none` heißt gleichzeitig (dazu § 29 Abs 2 GBG, siehe `GBG.Rangordnung`). -/
def frueher (zeitA zeitB : Nat) : Option Bool :=
  if zeitA < zeitB then some true else if zeitB < zeitA then some false else none

/-- Befund (§ 440): Wer früher ansucht, ist vorn; das ist nie wechselseitig. -/
theorem frueher_angesucht_geht_vor (a b : Nat) (h : a < b) :
    frueher a b = some true ∧ frueher b a = some false := by
  simp [frueher, h, Nat.not_lt.mpr (Nat.le_of_lt h)]

/-- Nicht-Leerheit: Hypothek mit Einverleibung (dinglich), ohne Einverleibung (persönlich), ohne
    Forderung (keines); Handpfand mit Verwahrung. Alle drei Ausgänge werden erreicht. -/
theorem beispiel_hypothek :
    let p : Pfandbestellung :=
      { sachart := .unbeweglich, gueltigeForderung := true, titel := some .vertrag,
        modus := true, imVerkehr := true }
    stand p = .dinglich ∧ stand { p with modus := false } = .nurPersoenlich ∧
    stand { p with gueltigeForderung := false } = .keines ∧
    stand { p with titel := none } = .keines ∧
    stand { p with sachart := .beweglich } = .dinglich ∧
    pfandart .beweglich = .handpfand ∧ pfandart .unbeweglich = .hypothek := by
  decide

/-- Beispiele zu § 440: früher (Tag 10 gegen Tag 30), später und gleichzeitig. -/
example : frueher 10 30 = some true ∧ frueher 30 10 = some false ∧ frueher 10 10 = none := by
  decide

end AustrianLawLean.ABGB.Pfandrecht
