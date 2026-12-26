import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Welches Gericht in Arbeits- und Sozialrechtssachen: erste Instanz (§ 3 ASGG) und Ort der Sozialrechtsklage (§ 7 Abs 1 und 4 ASGG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Arbeits- und Sozialgerichtsgesetz (Gesetzesnummer `10000813`): § 2 (`NOR12014408`), § 3 (`NOR12014409`), § 7 (`NOR40119934`), § 39 (`NOR40124905`). Zum 1. Jänner 2027 erhält § 7 eine neue Fassung (`NOR40279872`); Abs 1 und 4 haben dort denselben Wortlaut, geändert ist die Reihenfolge für Versicherte ohne Wohnsitz im Inland (Abs 2 Z 4).

**Befund** (`sozial_nur_wohnsitz`): Gegen den Bescheid der Sozialversicherung klagen Sie nur beim Gericht Ihres Wohnsitzes oder gewöhnlichen Aufenthalts.

**Befund** (`sozial_beispiele`): Beim Insolvenz-Entgelt zählt das Gericht, das über die Insolvenz entschieden hat, nicht Ihr Wohnsitz.

Zitate:
* § 2 Abs 2 ASGG: „In Wien wird ein Gerichtshof erster Instanz errichtet, der die Bezeichnung „Arbeits- und Sozialgericht Wien“ führt.“
* § 2 Abs 3 ASGG: „Der Sprengel des Arbeits- und Sozialgerichts Wien umfaßt das Gebiet des Sprengels des Landesgerichts für Zivilrechtssachen Wien.“
* § 3 ASGG: „In erster Instanz sind die Landesgerichte, für den Sprengel des Landesgerichts für Zivilrechtssachen Wien das Arbeits- und Sozialgericht Wien zur Entscheidung in Arbeits- und Sozialrechtssachen zuständig.“
* § 7 Abs 4 ASGG: „Für die im § 65 Abs. 1 Z 3 genannten Rechtsstreitigkeiten ist nur das Gericht örtlich zuständig, in dessen Sprengel der Sitz des Klägers liegt. Für die im § 65 Abs. 1 Z 7 genannten Rechtsstreitigkeiten ist nur das Gericht zuständig, in dessen Sprengel sich der Sitz des Gerichtes erster Instanz befindet, das über die Eröffnung des Insolvenzverfahrens oder in einer Angelegenheit nach dem § 1 Abs. 1 Z 1 bis 6 des Insolvenz-Entgeltsicherungsgesetzes (IESG), einen Beschluß gefaßt oder ein Urteil nach dem § 1a Abs. 1 IESG erlassen hat; hat ein ausländisches Gericht eine dieser Entscheidungen getroffen, die auf Grund von völkerrechtlichen Verträgen im Inland anerkannt wird, ist nur das Arbeits- und Sozialgericht Wien zuständig.“
* § 39 Abs 3 ASGG: „Vor den Gerichten erster Instanz müssen sich die Parteien nicht vertreten lassen.“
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
* @nicht-modelliert p39/abs1: beschleunigtes Verfahren, Verfahrensvorschrift.
* @nicht-modelliert p39/abs2: Sonderregeln für unvertretene Parteien.
* @nicht-modelliert p39/abs3: kein Vertretungszwang in erster Instanz; nur zitiert, keine Rechenregel.
* @nicht-modelliert p39/abs4: § 222 ZPO gilt nicht, Verfahrensvorschrift.
* @nicht-modelliert p39/abs5: Verfahrenshilfe.
* @nicht-modelliert p39/abs6: Ausfertigung von Befund und Gutachten.
* @nicht-modelliert p39/abs7: Zustellung an gesetzliche Interessenvertretungen.
Von § 7 Abs 4 nicht modelliert: die Entscheidung eines ausländischen Insolvenzgerichts (dann Arbeits- und Sozialgericht Wien); `sozialZustaendig` gibt dafür `none`, wie für Versicherte ohne Wohnsitz im Inland (Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 7 ASGG: Arbeits- und Sozialgericht Wien, Landesgerichte, Ort der Sozialrechtsklage | `erste_instanz_wien`, `sozial_nur_wohnsitz`, `sozial_beispiele`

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

/-- Die Sozialrechtssachen nach dem Ort, den § 7 für sie nennt. -/
inductive Sozialsache where
  /-- § 65 Abs 1 Z 1, 2, 4 bis 6 und 8: etwa Pension, Pflegegeld, Kranken- und Unfallversicherung, Sonderruhegeld, Kinderbetreuungsgeld, Familienzeitbonus. -/
  | leistung
  /-- § 65 Abs 1 Z 3: Ersatzansprüche der Träger der Sozialhilfe. -/
  | sozialhilfeErsatz
  /-- § 65 Abs 1 Z 7: Insolvenz-Entgelt. -/
  | insolvenzEntgelt
  deriving DecidableEq, Repr

/-- Die Orte im Inland, nach denen § 7 fragt; eine leere Liste: ein solcher Ort liegt nicht vor oder ist nicht bekannt. -/
structure Orte where
  /-- Sprengel von Wohnsitz oder gewöhnlichem Aufenthalt der versicherten Person. -/
  wohnsitzOderAufenthalt : List Nat
  /-- Sprengel des Sitzes des klagenden Trägers der Sozialhilfe. -/
  sitzKlaeger : List Nat
  /-- Sprengel des Sitzes des inländischen Gerichtes erster Instanz, das über die Insolvenz entschieden hat. -/
  sitzInsolvenzgericht : List Nat

/-- § 7 Abs 1 und 4: die Liste, die für die Sache zählt. -/
def massgebend : Sozialsache → Orte → List Nat
  | .leistung, o => o.wohnsitzOderAufenthalt
  | .sozialhilfeErsatz, o => o.sitzKlaeger
  | .insolvenzEntgelt, o => o.sitzInsolvenzgericht

/-- § 7 Abs 1 und 4: Ob das Gericht im Sprengel `gericht` örtlich zuständig ist.
    Ohne maßgebenden Ort im Inland regeln Abs 2 oder Abs 4 Satz 2 den Fall, das ist nicht modelliert: `none`.
    @key 10000813/p7/abs1
    @key 10000813/p7/abs4 -/
def sozialZustaendig (s : Sozialsache) (gericht : Nat) (o : Orte) : Option Ausgang :=
  if (massgebend s o).isEmpty then none
  else some (if (massgebend s o).contains gericht then .besteht else .ausgeschlossen)

/-- **Nur der maßgebende Ort:** Liegt ein solcher Ort vor, ist jedes andere Gericht ausgeschlossen. -/
theorem sozial_nur_wohnsitz (s : Sozialsache) (g : Nat) (o : Orte) (hi : massgebend s o ≠ []) (hg : g ∉ massgebend s o) :
    sozialZustaendig s g o = some .ausgeschlossen := by
  have h1 : (massgebend s o).isEmpty = false := by
    cases h : massgebend s o with
    | nil => exact absurd h hi
    | cons a l => rfl
  simp [sozialZustaendig, h1, hg]

/-- Wohnsitz im Sprengel 1, Sitz des Klägers 2, Insolvenzgericht 3: Jede Sache hat ihr eigenes Gericht; ohne maßgebenden Ort sagt das Modell nichts. -/
theorem sozial_beispiele :
    sozialZustaendig .leistung 1 ⟨[1], [2], [3]⟩ = some .besteht ∧
    sozialZustaendig .leistung 3 ⟨[1], [2], [3]⟩ = some .ausgeschlossen ∧
    sozialZustaendig .sozialhilfeErsatz 2 ⟨[1], [2], [3]⟩ = some .besteht ∧
    sozialZustaendig .sozialhilfeErsatz 1 ⟨[1], [2], [3]⟩ = some .ausgeschlossen ∧
    sozialZustaendig .insolvenzEntgelt 3 ⟨[1], [2], [3]⟩ = some .besteht ∧
    sozialZustaendig .insolvenzEntgelt 1 ⟨[1], [2], [3]⟩ = some .ausgeschlossen ∧
    sozialZustaendig .leistung 1 ⟨[], [2], [3]⟩ = none ∧ sozialZustaendig .insolvenzEntgelt 1 ⟨[1], [2], []⟩ = none := by
  decide

end AustrianLawLean.ASGG.Zustaendigkeit
