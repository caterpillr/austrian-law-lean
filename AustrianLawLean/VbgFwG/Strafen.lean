import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VbgFwG.Pflichten

/-!
# Vorarlberger Feuerpolizeiordnung: Verwaltungsübertretungen (§ 58)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Feuerpolizeiordnung (Vorarlberg, Gesetzesnummer 20000264), Gesamtfassung abgerufen am 27. Dezember 2026.
§ 58 `LVB40042750`.

## Geltungsbeginn

Die geltende Fassung des § 58 beruht auf LGBl. Nr. 43/2022 und gilt ab 1. Jänner 2023 (§ 59 Abs 4). Die Funktionen geben
davor `none`; frühere Fassungen sind nicht modelliert.

**§ 58 Abs 1 lit e Feuerpolizeiordnung:** „ohne Wissen der Feuerwehr vorsätzlich oder fahrlässig eine ungewöhnliche
Rauch- oder Lichtentwicklung verschuldet, wenn dadurch unnötig Feuerwehrmaßnahmen ausgelöst werden,“
**§ 58 Abs 2 und 3 Feuerpolizeiordnung (Auszug):** „… mit Geldstrafen bis zu 2.000 Euro zu bestrafen. (3) Der Versuch ist
strafbar.“

## Lesarten

* **lit e:** alle Merkmale müssen zusammen vorliegen (ohne Wissen der Feuerwehr, Verschulden, ungewöhnliche Entwicklung,
  unnötige Maßnahmen).

## Nicht modelliert

* Ob eine Vorschrift nach lit a bis d verletzt ist (§§ 1 bis 38: die Vorschriften selbst, teils in den Nachbarmodulen).
* § 58 Abs 3 (der Versuch ist strafbar; die Grenze des Versuchs ergibt sich aus § 8 VStG).
* Subsidiarität und Zusammentreffen (§ 22 VStG).
* Verschulden (§ 5 VStG), Verjährung (§ 31 VStG), Strafbemessung.

@nicht-modelliert 20000264/p58/abs3: Der Versuch ist strafbar; die Grenze des Versuchs ergibt sich aus § 8 VStG.

## Rechtsprechung

Abfrage ‚Feuerpolizeiordnung Vorarlberg‘ im RIS am 27. Dezember 2026 (VwGH 8, LVwG 6 Treffer): kein inhaltlicher Treffer zu § 58. Kein Ergebnis dieses Moduls stützt sich auf eine Entscheidung.
-/

-- Modultabelle: § 58 Feuerpolizeiordnung Vorarlberg (Übertretungen, Geldstrafe bis 2 000 Euro) | `rauch_braucht_alles`

namespace AustrianLawLean.VbgFwG.Strafen

open AustrianLawLean.Grundlagen

/-- § 59 Abs 4: Fassung des LGBl. Nr. 43/2022. -/
def giltAb : Datum := ⟨2023, 1, 1⟩

/-- Die Tatbestände des § 58 Abs 1. -/
inductive Tat where
  /-- lit a: Vorschrift der §§ 1, 2, 3 Abs 1 oder 2, 4 bis 6, 15 Abs 1, 17 Abs 2, 22 Abs 1 oder 2 oder 31 Abs 1 letzter Satz. -/
  | vorschrift (zuwidergehandelt : Bool)
  /-- lit b: Anordnung nach § 2 Abs 5, § 14, § 17 Abs 3, § 24 Abs 6, § 36 Abs 2 und 3 oder § 38. -/
  | anordnung (zuwidergehandelt : Bool)
  /-- lit c: Inhaber einer Bewilligung nach § 3 Abs 3 und 4 verletzt § 2, eine Verordnung nach § 2 Abs 4 oder eine Auflage. -/
  | bewilligung (inhaber zuwidergehandelt : Bool)
  /-- lit d: Verordnung nach diesem Gesetz. -/
  | verordnung (zuwidergehandelt : Bool)
  /-- lit e: Rauch oder Licht ohne Wissen der Feuerwehr. -/
  | rauch (ohneWissen verschuldet ungewoehnlich unnoetigeMassnahmen : Bool)
  /-- lit f: Feuerwehrmedaille nach § 47a ohne Verleihung oder nach Entziehung. -/
  | medaille (traegt verliehenUndNichtEntzogen : Bool)
  deriving DecidableEq, Repr

/-- § 58 Abs 1 lit a bis f: Ist der Tatbestand verwirklicht?
@key 20000264/p58/abs1 -/
def verwirklicht (tag : Datum) : Tat → Option Bool := fun t =>
  if Datum.lt tag giltAb then none else
  some (match t with
    | .vorschrift z => z
    | .anordnung z => z
    | .bewilligung i z => i && z
    | .verordnung z => z
    | .rauch w v u m => w && v && u && m
    | .medaille t ok => t && !ok)

/-- § 58 Abs 2: Höchststrafe in Cent. Gerechnet in `VbgFwG.Pflichten.hoechststrafe` (dort derselbe Betrag für jeden
Tatbestand und den Versuch), ab 1. Jänner 2023.
@key 20000264/p58/abs2 -/
def hoechststrafe (tag : Datum) : Option Nat :=
  VbgFwG.Pflichten.hoechststrafe .pflichtVerletzt false tag

/-- Bei lit e fehlt ein Merkmal, so ist der Tatbestand nicht verwirklicht. -/
theorem rauch_braucht_alles (w v u m : Bool) :
    verwirklicht ⟨2026, 1, 1⟩ (.rauch w v u m) = some true ↔ w = true ∧ v = true ∧ u = true ∧ m = true := by
  cases w <;> cases v <;> cases u <;> cases m <;> decide

/-! ## Beispiele -/

example : verwirklicht ⟨2026, 1, 1⟩ (.rauch true true true true) = some true := (rauch_braucht_alles _ _ _ _).2 (by decide)
example : verwirklicht ⟨2026, 1, 1⟩ (.rauch true true true false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.vorschrift true) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.anordnung false) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.bewilligung true true) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.bewilligung false true) = some false := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.verordnung true) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.medaille true false) = some true := by decide +kernel
example : verwirklicht ⟨2026, 1, 1⟩ (.medaille true true) = some false := by decide +kernel
example : verwirklicht ⟨2022, 12, 31⟩ (.vorschrift true) = none := by decide +kernel
example : verwirklicht ⟨2023, 1, 1⟩ (.vorschrift true) = some true := by decide +kernel
example : hoechststrafe ⟨2023, 1, 1⟩ = some 200000 := by decide +kernel
example : hoechststrafe ⟨2022, 12, 31⟩ = none := by decide +kernel

end AustrianLawLean.VbgFwG.Strafen
