import AustrianLawLean.SMG.Geltung

/-!
# Auskunftsbeschränkung (§ 42 SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 42 (`NOR40139153`).
Abs 1 lautet so seit dem 29. April 2011 (§ 47 Abs 11), Abs 2 seit dem 1. September 2012 (§ 47 Abs 12); für frühere
Urteile keine Antwort (frühere Fassungen `NOR40093202`, `NOR40128106`, nicht modelliert).

Zitate:
* **§ 42 SMG:**
  * § 42 Abs 1 Satz 1: „Wird ein Rechtsbrecher, der Suchtmittel missbraucht hat, nach § 27 oder § 30 zu einer sechs Monate nicht übersteigenden Freiheitsstrafe verurteilt, so unterliegt die Verurteilung mit ihrer Rechtskraft der Beschränkung der Auskunft im Sinne des § 6 Abs. 1 und 2 des Tilgungsgesetzes 1972, BGBl. Nr. 68.“
  * § 42 Abs 1 Satz 2: „§ 6 Abs. 4 bis 6 des genannten Bundesgesetzes ist anzuwenden.“
  * § 42 Abs 2: „Liegen die Voraussetzungen des Abs. 1 vor, so hat das Gericht dies im Urteil festzustellen und der Landespolizeidirektion Wien mittels Strafkarte (§ 3 Strafregistergesetz 1968, BGBl. Nr. 277) mitzuteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze zu § 42 (1 Treffer). VwGH und VfGH nicht abgefragt.
* § 42, OGH **RS0110955** (`ECLI:AT:OGH0002:1998:RS0110955`, 11Os119/98; 11Os132/14t (11Os133/14i); 2014-12-09): »Liegen die Voraussetzungen der Beschränkung der Auskunft gemäß § 23 Abs 1 SGG über die Verurteilung eines Rechtsbrechers, der Suchtgift mißbraucht hat (nach § 16 SGG wegen einer mit höchstens sechsmonatigen Freiheitsstrafe bedrohten Handlung) im Sinn des § 6 Abs 1 und Abs 2 TilgG 1972 vor, so hat das Gericht - sofern sich die Auskunfstbeschränkung nicht ohnedies aus § 6 TilgG 1972 ergibt - dies im Urteilstenor festzustellen und diese Feststellung der Bundespolizeidirektion Wien mittels Strafkarte mitzuteilen (§ 23 Abs 2 SGG). Gleiches gilt nunmehr gemäß § 42 SMG für Schuldsprüche nach §§ 27 Abs 1 und 30 Abs 1 SMG.«

RS0110955 (1998) betrifft die alte Fassung und die Feststellungspflicht, die heute Abs 2 regelt.

## Spannungen

Keine.

## Befunde

* **Nur Freiheitsstrafe bis sechs Monate wegen § 27 oder § 30 (`smg42Grenze`):** Für eine Geldstrafe sagt § 42 nichts
  (dafür gilt § 6 TilgG, siehe `TilgG.Auskunft`).
* **§ 6 Abs 1, 2 und 4 bis 6 TilgG** gelten mit; wer trotzdem Auskunft bekommt, rechnet `TilgG.Auskunft`.

**Annahmen:** „Suchtmittel missbraucht hat“ ist Eingabewert.

## Nicht modelliert

* Die Tilgung selbst und die Ausnahmen für bestimmte Empfänger (`TilgG.Auskunft.Empfaenger.beschraenktErlaubt`).
* @nicht-modelliert p42/abs1/satz2: Verweis auf § 6 Abs 4 bis 6 TilgG
* @nicht-modelliert p42/abs2: Folge ohne eigene Voraussetzung (bei den Voraussetzungen des Abs 1: Feststellung im Urteil,
  Strafkarte an die Landespolizeidirektion Wien)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 42 SMG, § 6 TilgG | `smg42Grenze`

namespace AustrianLawLean.SMG.Auskunft

open AustrianLawLean.Grundlagen

/-- Die Strafnorm der Verurteilung. -/
inductive Norm where
  | s27
  | s30
  | andere
  deriving DecidableEq, Repr

/-- § 42 Abs 1: Unterliegt die Verurteilung mit Rechtskraft der Beschränkung der Auskunft? `false` heißt: nicht
    nach § 42. `freiheitsstrafeMonate` ist `none` bei einer Geldstrafe.

    * @key p42/abs1/satz1 -/
def beschraenkt (norm : Norm) (missbrauch : Bool) (freiheitsstrafeMonate : Option Nat) : Bool :=
  missbrauch && norm != .andere &&
    (match freiheitsstrafeMonate with
     | some m => decide (m ≤ 6)
     | none => false)

/-- § 42 für ein Urteil am Tag `tag`. -/
def ergebnis (tag : Datum) (norm : Norm) (missbrauch : Bool) (m : Option Nat) : Option Bool :=
  Geltung.ab Geltung.abAuskunft2011 tag (beschraenkt norm missbrauch m)

/-! ## Sätze -/

/-- Sechs Monate sind noch erfasst, sieben nicht; Geldstrafe und andere Normen nicht. -/
theorem smg42Grenze :
    beschraenkt .s27 true (some 6) = true ∧ beschraenkt .s30 true (some 7) = false ∧
    beschraenkt .s27 true none = false ∧ beschraenkt .andere true (some 3) = false ∧
    beschraenkt .s27 false (some 3) = false ∧
    ergebnis ⟨2011, 4, 28⟩ .s27 true (some 3) = none ∧ ergebnis ⟨2011, 4, 29⟩ .s27 true (some 3) = some true := by
  decide

end AustrianLawLean.SMG.Auskunft
