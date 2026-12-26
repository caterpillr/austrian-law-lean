import AustrianLawLean.Grundlagen.Datum

/-!
# Form des Erbverzichts (§ 551 Abs 1 ABGB)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 551 (`NOR40172833`).

Zitate:
* **§ 551 Abs 1 ABGB:** „Wer über sein Erbrecht gültig verfügen kann, kann auch durch Vertrag mit dem Verstorbenen im Voraus darauf verzichten. Der Vertrag bedarf zu seiner Gültigkeit der Aufnahme eines Notariatsakts oder der Beurkundung durch gerichtliches Protokoll; die Aufhebung des Vertrags bedarf der Schriftform.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

Ob der Verzicht auch den Pflichtteil erfasst (Abs 2), regelt nicht die Form. Keine Rechtsprechung abgefragt. Keine
Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 551 Abs 1 ABGB (Erbverzicht: Notariatsakt oder gerichtliches Protokoll; Aufhebung schriftlich) | `verzicht_form`

/-! @nicht-modelliert 10001622/p551/abs1/satz1: Wer über sein Erbrecht verfügen kann (Verfügungsfähigkeit).
    @nicht-modelliert 10001622/p551/abs2: Reichweite des Verzichts. -/

namespace AustrianLawLean.ABGB.Erbverzicht

/-- Die Form, in der der Verzichtsvertrag oder seine Aufhebung geschlossen wird. -/
inductive Form where
  | notariatsakt
  | gerichtsprotokoll
  | schriftlich
  | muendlich
  deriving DecidableEq, Repr

/-- § 551 Abs 1 Satz 2: Der Verzichtsvertrag braucht Notariatsakt oder gerichtliches Protokoll.
    @key 10001622/p551/abs1/satz2 -/
def verzichtFormgueltig : Form → Bool
  | .notariatsakt | .gerichtsprotokoll => true
  | .schriftlich | .muendlich => false

/-- § 551 Abs 1 Satz 2 Halbsatz 2: Die Aufhebung braucht die Schriftform; die strengeren Formen erfüllen sie auch.
    @key 10001622/p551/abs1/satz2 -/
def aufhebungFormgueltig : Form → Bool
  | .muendlich => false
  | _ => true

/-- Verzicht nur vor Notar oder Gericht, Aufhebung genügt schriftlich. -/
theorem verzicht_form :
    verzichtFormgueltig .schriftlich = false ∧ verzichtFormgueltig .notariatsakt = true ∧
    verzichtFormgueltig .gerichtsprotokoll = true ∧ aufhebungFormgueltig .schriftlich = true ∧
    aufhebungFormgueltig .muendlich = false := by decide

end AustrianLawLean.ABGB.Erbverzicht
