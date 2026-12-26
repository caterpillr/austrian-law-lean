import AustrianLawLean.Draussen.Begriffe

/-!
# Steiermärkisches Baumschutzgesetz 1989: wann ein Baum geschützt ist

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20000912`, Stand 25. Dezember 2026: § 1 (`LST40027987`), § 2 (`LST40027988`), § 2a (Ersatzpflanzung und Ausgleichszahlung); § 11 Stmk. Naturschutzgesetz 2017 (`LST40021199`, Naturdenkmal). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1 Abs 3:** „Das Schalenobst (Nußbäume und Edelkastanien), Maulbeerbäume und Speierlinge (sorbus domestica) sind nach den Bestimmungen dieses Gesetzes geschützt.“
* **§ 2 Abs 2 Z 3:** „das Ausmaß der Ersatzpflanzung;“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Ohne Verordnung der Gemeinde (Baumschutzzone) schützt das Gesetz keinen Baum (`stmk_ohne_verordnung`).
* **Befund:** Obstbäume sind ausgenommen (`stmk_obstbaum`), Nussbäume, Edelkastanien, Maulbeerbäume und Speierlinge in der Zone
  ab dem Mindestumfang geschützt (`stmk_schalenobst`).

## Nicht modelliert

* § 1 Abs 2 im Einzelnen (Wald, Betriebsbäume, Dachgärten, Friedhöfe, Kleingartenanlagen u. a.) als eine Eingabe `ausgenommen`; Inhalt der Verordnung (Anzeige, Ersatzpflanzung, Ausgleichszahlung, §§ 2a, 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Baumschutz in der Steiermark nur in einer Baumschutzzone der Gemeinde (§§ 1, 2 Stmk. BaumschutzG) | `stmk_ohne_verordnung`, `stmk_obstbaum`

set_option autoImplicit false

namespace AustrianLawLean.StmkBaumSchG.Schutz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- Art des Baums für § 1 Abs 2 und 3. -/
inductive Art where
  | keinObstbaum
  /-- Obstbaum außer Nuss, Edelkastanie, Maulbeere, Speierling. -/
  | obstbaum
  /-- Nussbaum, Edelkastanie, Maulbeerbaum, Speierling. -/
  | schalenobstMaulbeereSpeierling
  deriving DecidableEq, Repr

/-- §§ 1, 2: geschützt in einer Baumschutzzone (`inZone`), wenn der Stammumfang den Mindestumfang der Verordnung erreicht
(`mindestumfangErreicht`) und keine Ausnahme greift.

@key 20000912/p1/abs2
@key 20000912/p1/abs3
@key 20000912/p2/abs1

@nicht-modelliert 20000912/p1/abs1: Ziel des Gesetzes, kein Tatbestand
@nicht-modelliert 20000912/p2/abs2: Inhalt der Verordnung, nicht modelliert -/
def geschuetzt (inZone mindestumfangErreicht : Wertung) (art : Art) (ausgenommen : Bool) : Wertung :=
  und inZone (und mindestumfangErreicht (ofBool (art != .obstbaum && !ausgenommen)))

/-- Ohne Verordnung kein Schutz. -/
theorem stmk_ohne_verordnung (m : Wertung) (a : Art) (x : Bool) : geschuetzt .nein m a x = .nein := by
  cases m <;> cases a <;> cases x <;> rfl

/-- Obstbäume sind ausgenommen. -/
theorem stmk_obstbaum (z m : Wertung) (x : Bool) : geschuetzt z m .obstbaum x = .nein := by
  cases z <;> cases m <;> cases x <;> rfl

/-- **Satz:** Schalenobst ist in der Zone ab dem Mindestumfang geschützt, darunter nicht. -/
theorem stmk_schalenobst :
    geschuetzt .ja .ja .schalenobstMaulbeereSpeierling false = .ja ∧
    geschuetzt .ja .nein .schalenobstMaulbeereSpeierling false = .nein ∧ geschuetzt .ja .nein .keinObstbaum false = .nein := by
  decide

/-- Wer den Baum schützt: die Gemeinde durch Verordnung; daneben die Behörde als Naturdenkmal (§ 11 StNSchG 2017). -/
def baumSchuetzer : List Schuetzer := [.gemeindeVerordnung, .behoerdeNaturdenkmal]

/-- § 2a: Die Behörde schreibt Ersatzpflanzung oder Ausgleichszahlung vor. -/
def ersatzRegel : Ersatzregel := .bescheidPflanzungOderZahlung

end AustrianLawLean.StmkBaumSchG.Schutz
