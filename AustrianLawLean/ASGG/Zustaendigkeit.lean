import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Welches Gericht in Arbeits- und Sozialrechtssachen: erste Instanz (§ 3 ASGG) und Ort der Sozialrechtsklage (§ 7 Abs 1 ASGG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Arbeits- und Sozialgerichtsgesetz (Gesetzesnummer `10000813`): § 2 (`NOR12014408`), § 3 (`NOR12014409`), § 7 (`NOR40119934`). Zum 1. Jänner 2027 erhält § 7 eine neue Fassung (`NOR40279872`); Abs 1 hat dort denselben Wortlaut, geändert ist die Reihenfolge für Versicherte ohne Wohnsitz im Inland (Abs 2 Z 4).

Zitate:
* § 2 Abs 2 ASGG: „In Wien wird ein Gerichtshof erster Instanz errichtet, der die Bezeichnung „Arbeits- und Sozialgericht Wien“ führt.“
* § 2 Abs 3 ASGG: „Der Sprengel des Arbeits- und Sozialgerichts Wien umfaßt das Gebiet des Sprengels des Landesgerichts für Zivilrechtssachen Wien.“
* § 3 ASGG: „In erster Instanz sind die Landesgerichte, für den Sprengel des Landesgerichts für Zivilrechtssachen Wien das Arbeits- und Sozialgericht Wien zur Entscheidung in Arbeits- und Sozialrechtssachen zuständig.“
* § 7 Abs 1 ASGG: „Für die im § 65 Abs. 1 Z 1, 2, 4 bis 6 und 8 genannten Rechtsstreitigkeiten ist nur das Gericht örtlich zuständig, in dessen Sprengel der Wohnsitz oder gewöhnliche Aufenthalt des Versicherten liegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur "ASGG §3"` und `"ASGG §7"`, Gericht Justiz, Rechtssätze, je drei Treffer).
* **OGH RS0046279** (zu § 7 ASGG): »Die Zuständigkeitsnorm des § 7 ASGG steht einer Delegierung nicht entgegen: sie schließt zwar die Gerichtsstände der JN aus, lässt aber § 31 JN unberührt.« Die Delegierung ist nicht modelliert.
* **OGH RS0085478** (zu § 7 ASGG): »Auch im Rahmen des § 7 ASGG sind infolge Verweisung auf § 66 JN die dort angeführten Kriterien maßgeblich.« Welche Sprengel zu Wohnsitz und gewöhnlichem Aufenthalt gehören, ist hier Eingabe.

## Nicht modelliert

Die Gerichtsstände in Arbeitsrechtssachen (§ 4 ASGG) stehen in `DHG.Arbeitsgericht`.

* @nicht-modelliert p2/abs1: Berufung der ordentlichen Gerichte und Verweis auf die Vorschriften für bürgerliche Rechtssachen, keine eigene Rechenregel.
* @nicht-modelliert p2/abs4: Anwendung der Vorschriften für die Landesgerichte auf das Arbeits- und Sozialgericht Wien.
* @nicht-modelliert p7/abs2: Gerichte für Versicherte ohne Wohnsitz und gewöhnlichen Aufenthalt im Inland.
* @nicht-modelliert p7/abs3: Wechsel des Wohnsitzes während des Verfahrens.
* @nicht-modelliert p7/abs4: die Fälle des § 65 Abs 1 Z 3 und 7 mit eigenen Gerichtsständen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 7 Abs 1 ASGG: Arbeits- und Sozialgericht Wien, Landesgerichte, Ort der Sozialrechtsklage | `erste_instanz_wien`, `sozial_nur_wohnsitz`

namespace AustrianLawLean.ASGG.Zustaendigkeit

open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Gerichte erster Instanz in Arbeits- und Sozialrechtssachen (§ 3). -/
inductive ErsteInstanz where
  | landesgericht
  | arbeitsUndSozialgerichtWien
  deriving DecidableEq, Repr

/-- § 3: das Arbeits- und Sozialgericht Wien für den Sprengel des Landesgerichts für Zivilrechtssachen Wien, sonst die
    Landesgerichte. Die Abs 2 und 3 des § 2 errichten das Gericht und bestimmen seinen Sprengel.
    @key 10000813/p3@NOR12014409
    @key 10000813/p2/abs2
    @key 10000813/p2/abs3 -/
def ersteInstanz (imSprengelLgZrsWien : Bool) : ErsteInstanz :=
  if imSprengelLgZrsWien then .arbeitsUndSozialgerichtWien else .landesgericht

/-- Nur im Sprengel des Landesgerichts für Zivilrechtssachen Wien entscheidet das Arbeits- und Sozialgericht Wien. -/
theorem erste_instanz_wien (w : Bool) : ersteInstanz w = .arbeitsUndSozialgerichtWien ↔ w = true := by
  cases w <;> decide

/-- § 7 Abs 1: Ob das Gericht im Sprengel `gericht` für eine Sozialrechtssache des § 65 Abs 1 Z 1, 2, 4 bis 6 und 8
    örtlich zuständig ist. `inland` sind die Sprengel, in denen Versicherte ihren Wohnsitz oder gewöhnlichen Aufenthalt
    haben. Ohne einen solchen im Inland gilt Abs 2 (nicht modelliert): `nichtGeregelt`.
    @key 10000813/p7/abs1 -/
def sozialZustaendig (gericht : Nat) (inland : List Nat) : Ausgang :=
  if inland.isEmpty then .nichtGeregelt
  else if inland.contains gericht then .besteht
  else .ausgeschlossen

/-- **Nur der Wohnsitz oder Aufenthalt:** Liegt ein solcher im Inland, ist jedes andere Gericht ausgeschlossen. -/
theorem sozial_nur_wohnsitz (g : Nat) (inland : List Nat) (hi : inland ≠ []) (hg : g ∉ inland) :
    sozialZustaendig g inland = .ausgeschlossen := by
  cases inland with
  | nil => exact absurd rfl hi
  | cons a l => simp [sozialZustaendig, hg]

/-- Das Gericht am Wohnsitz ist zuständig; ohne inländischen Wohnsitz oder Aufenthalt sagt Abs 1 nichts. -/
theorem sozial_beispiele :
    sozialZustaendig 1 [1, 2] = .besteht ∧ sozialZustaendig 2 [1, 2] = .besteht ∧
    sozialZustaendig 3 [1, 2] = .ausgeschlossen ∧ sozialZustaendig 1 [] = .nichtGeregelt := by
  decide

end AustrianLawLean.ASGG.Zustaendigkeit
