import AustrianLawLean.Grundlagen.Abgabenarten

/-!
# Nebenansprüche, Abgabenvorschriften und Einnahmen (§ 3 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Bundesabgabenordnung (Gesetzesnummer `10003940`) § 3 (`NOR40246277`).
Die Arten der Nebenansprüche und der Anwendungsbereich nach § 1 stehen in `Grundlagen/Abgabenarten.lean`.

Zitate:
* **§ 3 Abs 3 BAO:** „Abgabenvorschriften im Sinn dieses Bundesgesetzes sind die Bundesabgabenordnung sowie alle Abgaben im Sinn des Abs. 1 und das Tabakmonopol (§ 2 lit. b) regelnden oder sichernden“
* **§ 3 Abs 4 BAO:** „Die von den Abgabenbehörden des Bundes zu Beiträgen zu erhebenden Nebenansprüche sind Einnahmen des Bundes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Befund:** Die BAO selbst ist Abgabenvorschrift; eine Verordnung nicht, weil Abs 3 sie nicht nennt (`abgabenvorschriften_beispiele`).

## Nicht modelliert

* Ob eine Vorschrift eine Abgabe oder das Tabakmonopol regelt oder sichert (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 BAO | `abgabenvorschriften_beispiele`

namespace AustrianLawLean.BAO.Begriffe3

open AustrianLawLean.Grundlagen.Abgabenarten

/-- § 3 Abs 2: Ist der Anspruch ein Nebenanspruch (Abgabenerhöhung, Verspätungszuschlag und Zinsen, Verfahrenskosten und Strafen,
    Nebengebühren; `Grundlagen.Abgabenarten.Nebenanspruch`)?
    @key 10003940/p3/abs2/satz1, 10003940/p3/abs2/lita, 10003940/p3/abs2/litb, 10003940/p3/abs2/litc, 10003940/p3/abs2/litd
    @nicht-modelliert 10003940/p3/abs1: Abgabenbegriff der BAO, gerechnet in `Grundlagen.Abgabenarten.unterliegtBAO`
    @nicht-modelliert 10003940/p3/abs5: Verweise auf andere Bundesgesetze gelten in der jeweils geltenden Fassung
    @nicht-modelliert 10003940/p3/abs6: Geschlechterform -/
def istNebenanspruch : Anspruch → Bool
  | .nebenanspruch _ => true
  | .hauptabgabe _ => false

/-- Die Rechtsquellen, die § 3 Abs 3 BAO nennt. -/
inductive Rechtsquelle where
  /-- Die Bundesabgabenordnung selbst. -/
  | bao
  /-- Unmittelbar wirksame Rechtsvorschriften der Europäischen Union (lit a). -/
  | unionsrecht
  /-- Bundesgesetze (lit b). -/
  | bundesgesetz
  /-- Landesgesetze (lit c). -/
  | landesgesetz
  /-- Beschlüsse der Gemeindevertretung auf Grund des freien Beschlussrechtes (lit d). -/
  | gemeindebeschluss
  /-- Etwas anderes (etwa eine Verordnung). -/
  | andere
  deriving DecidableEq, Repr

/-- § 3 Abs 3 BAO: Abgabenvorschrift im Sinn der BAO ist die BAO selbst, sonst eine der genannten Quellen, die eine Abgabe nach
    Abs 1 oder das Tabakmonopol regelt oder sichert.
    @key 10003940/p3/abs3/satz1, 10003940/p3/abs3/lita, 10003940/p3/abs3/litb, 10003940/p3/abs3/litc, 10003940/p3/abs3/litd -/
def istAbgabenvorschrift (quelle : Rechtsquelle) (regeltOderSichertAbgabeOderMonopol : Bool) : Bool :=
  quelle == .bao || (quelle != .andere && regeltOderSichertAbgabeOderMonopol)

/-- § 3 Abs 4 BAO: Nebenansprüche, die die Abgabenbehörden des Bundes zu Beiträgen erheben, sind Einnahmen des Bundes. `none`:
    Abs 4 sagt nichts.
    @key 10003940/p3/abs4 -/
def nebenanspruchBundeseinnahme (vonBundesabgabenbehoerde zuBeitraegen : Bool) : Option Bool :=
  if vonBundesabgabenbehoerde && zuBeitraegen then some true else none

theorem abgabenvorschriften_beispiele :
    istNebenanspruch (.nebenanspruch .nebengebuehren) = true ∧ istNebenanspruch (.hauptabgabe ⟨.steuer, .bund, .gemeinschaftlichBund⟩) = false ∧
    istAbgabenvorschrift .bao false = true ∧ istAbgabenvorschrift .landesgesetz true = true ∧
    istAbgabenvorschrift .landesgesetz false = false ∧ istAbgabenvorschrift .gemeindebeschluss true = true ∧
    istAbgabenvorschrift .unionsrecht true = true ∧ istAbgabenvorschrift .andere true = false ∧
    nebenanspruchBundeseinnahme true true = some true ∧ nebenanspruchBundeseinnahme true false = none ∧
    nebenanspruchBundeseinnahme false true = none := by decide

end AustrianLawLean.BAO.Begriffe3
