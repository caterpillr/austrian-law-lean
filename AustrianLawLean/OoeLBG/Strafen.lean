import AustrianLawLean.BgldLBG.Strafen

/-!
# Oö. Leichenbestattungsgesetz 1985: Verwaltungsstrafen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Leichenbestattungsgesetz 1985, Gesetzesnummer 10000224, Fassung vom 25. Dezember 2026, CC BY 4.0.
**§ 39** (`LOO40024889`, in Kraft seit 19. April 2024).

**§ 39 Abs 1:** „Wer einem Gebot oder Verbot dieses Gesetzes zuwiderhandelt, wer eine Handlung setzt, die nach diesem Gesetz
einer behördlichen Bewilligung oder der Zustimmung eines behördlichen Organes bedarf, ohne daß die Bewilligung bzw.
Zustimmung vorliegt, ferner wer Pietät und Würde einer Bestattungsanlage gröblich verletzt, wird, sofern die Tat nicht nach
anderen Vorschriften mit strengerer Strafe bedroht oder gerichtlich strafbar ist, von der Behörde mit einer Geldstrafe bis zu
3.000 Euro bestraft.“ Abs 2: „Der Versuch ist strafbar.“

## Geltungsbeginn

Diese Fassung gilt seit 19. April 2024. Die Fassung davor (`LOO40003435`) sah höchstens 220 Euro vor, in besonders schweren
Fällen oder bei wiederholter Übertretung daneben Arrest bis zu einer Woche. `strafbarkeit` sagt für frühere Taten nichts
(`none`).

§ 8 VStG (`NOR12063090`): Versuch nur bei Vorsatz (Abs 1), straflos bei freiwilligem Rücktritt (Abs 2). Daher die Eingaben
`vorsatz` und `ruecktritt`, die nur beim Versuch zählen.

## Lesarten

* Die Pietätsverletzung zählt nur, wenn sie gröblich ist.
* Höchstbetrag ist der Strafrahmen; Strafbemessung und Verjährung sind nicht modelliert.

## Nicht modelliert

* Verschulden und Zurechnungsfähigkeit (§§ 3 bis 6 VStG): `uebertretung` setzt voraus, dass beides vorliegt und kein
  Rechtfertigungsgrund greift.
* § 39 Abs 3 (Herstellung des gesetzmäßigen Zustands), Strafbemessung, Verjährung.
-/

-- Modultabelle: § 39 Oö. Leichenbestattungsgesetz 1985, Verwaltungsstrafen | `strengere_verdraengt`, `nur_groeblich`

namespace AustrianLawLean.OoeLBG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.BgldLBG.Strafen (Strafbarkeit)

/-- Inkrafttreten der modellierten Fassung. -/
def inKraft : Datum := ⟨2024, 4, 19⟩

/-- Die Tat. -/
structure Tat where
  zuwiderhandlung : Bool
  /-- Bewilligungs- oder zustimmungspflichtige Handlung ohne Bewilligung oder Zustimmung. -/
  ohneBewilligung : Bool
  pietaetVerletzt : Bool
  /-- Die Pietätsverletzung ist gröblich. -/
  groeblich : Bool
  versuch : Bool
  /-- Vorsätzlich (zählt nur beim Versuch). -/
  vorsatz : Bool
  /-- Freiwillig zurückgetreten (zählt nur beim Versuch). -/
  ruecktritt : Bool
  /-- Nach anderen Vorschriften mit strengerer Strafe bedroht. -/
  strengereStrafe : Bool
  gerichtlich : Bool

/-- § 39 Abs 1 und 2: Höchststrafe 3 000 Euro, der Versuch ist strafbar, mit den Grenzen des § 8 VStG. -/
def strafbarkeit (tattag : Datum) (t : Tat) : Option Strafbarkeit :=
  if !Datum.le inKraft tattag then none else
  some <|
    if !(t.zuwiderhandlung || t.ohneBewilligung || (t.pietaetVerletzt && t.groeblich)) ||
        (t.versuch && (!t.vorsatz || t.ruecktritt)) then .nichtErfasst
    else if t.strengereStrafe || t.gerichtlich then .verdraengt
    else .uebertretung 300000

/-- Eine bloß leichte Pietätsverletzung ohne anderen Verstoß ist nicht erfasst. -/
theorem nur_groeblich (d : Datum) (h : Datum.le inKraft d = true) :
    strafbarkeit d ⟨false, false, true, false, false, false, false, false, false⟩ = some .nichtErfasst := by
  simp [strafbarkeit, h]

/-- Anwendung: 2026. -/
example : strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, true, false, false, false, false, false, false⟩ = some .nichtErfasst :=
  nur_groeblich _ (by decide)

/-- Eine strengere Strafdrohung oder Gerichtszuständigkeit schließt die Übertretung aus. -/
theorem strengere_verdraengt (d : Datum) (t : Tat) (h : (t.strengereStrafe || t.gerichtlich) = true) (n : Nat) :
    strafbarkeit d t ≠ some (.uebertretung n) := by
  unfold strafbarkeit
  split
  · simp
  · split <;> simp_all

/-- Anwendung: zugleich strenger bedroht. -/
example : strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, false, false, false, true, false⟩ ≠ some (.uebertretung 300000) :=
  strengere_verdraengt _ _ rfl _

/-- Versuch: ohne Vorsatz oder nach Rücktritt nicht strafbar. -/
theorem versuch_faelle :
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, true, true, false, false, false⟩ = some (.uebertretung 300000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, true, false, false, false, false⟩ = some .nichtErfasst ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, true, true, true, false, false⟩ = some .nichtErfasst := by decide

/-- Fälle: jede der drei Tatvarianten, die Grenze des Inkrafttretens, die Verdrängung. -/
theorem straf_faelle_ooe :
    strafbarkeit ⟨2024, 4, 19⟩ ⟨false, true, false, false, false, false, false, false, false⟩ = some (.uebertretung 300000) ∧
    strafbarkeit ⟨2024, 4, 18⟩ ⟨false, true, false, false, false, false, false, false, false⟩ = none ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, true, true, false, false, false⟩ = some (.uebertretung 300000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨false, false, true, true, false, false, false, false, false⟩ = some (.uebertretung 300000) ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, false, false, false, true, false⟩ = some .verdraengt ∧
    strafbarkeit ⟨2026, 1, 1⟩ ⟨true, false, false, false, false, false, false, false, true⟩ = some .verdraengt := by decide

end AustrianLawLean.OoeLBG.Strafen
