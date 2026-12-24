import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VbVG.Geltung

/-!
# Sicherung der Geldbuße (§ 20 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 20
(`NOR40095484`).

Die Stammfassung ist gelesen (historisch `NOR40071351`: einstweilige Verfügung des Untersuchungsrichters), nicht modelliert.

Zitate:
* **§ 20 VbVG:**
  * § 20 Satz 1 VbVG: „Ist ein belangter Verband dringend verdächtig, für eine bestimmte Straftat verantwortlich zu sein, und ist anzunehmen, dass über ihn eine Verbandsgeldbuße verhängt werden wird, so hat das Gericht auf Antrag der Staatsanwaltschaft zur Sicherung der Geldbuße eine Beschlagnahme gemäß §§ 109 Z 2 und 115 Abs. 1 Z 3 StPO anzuordnen, wenn und soweit auf Grund bestimmter Tatsachen zu befürchten ist, dass andernfalls die Einbringung gefährdet oder wesentlich erschwert würde.“
  * § 20 Satz 2 VbVG: „Im Übrigen ist § 115 Abs. 4 bis 6 StPO anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Rechtssätze zu § 20 VbVG: 0 Treffer; Volltextsuche 0 Treffer.

## Spannungen

* **Bedingte Nachsicht.** Die Erläuterungen (RV 994 BlgNR 22. GP) meinen, gesichert werden könne nur, soweit keine bedingte Nachsicht zu
  erwarten ist. Der Wortlaut sagt „zur Sicherung der Geldbuße“; das Modell verlangt die erwartete Verhängung und den gefährdeten Betrag,
  nicht eine Prognose zur Nachsicht.

**Annahmen:** Die Verdachtsstufe, die Erwartung der Geldbuße und die Befürchtung auf Grund bestimmter Tatsachen sind Wertungen; der Umfang
(„wenn und soweit“) ist der gefährdete Betrag in Cent, höchstens die erwartete Buße.

## Nicht modelliert

Die Beschlagnahme selbst (§§ 109 Z 2, 115 StPO) und § 115 Abs 4 bis 6 StPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 VbVG (Beschlagnahme zur Sicherung der Geldbuße) | `vbvgSicherung_faelle`

namespace AustrianLawLean.VbVG.Sicherung

open Grundlagen Grundlagen.Wertung Geltung

/-- Das Ergebnis. -/
inductive Anordnung where
  /-- Die Beschlagnahme ist anzuordnen, und zwar über diesen Betrag. -/
  | anzuordnen (soweit : Nat)
  | nichtNachParagraph20
  | offen
  deriving DecidableEq, Repr

/-- § 20 Satz 1 (seit 2008): Hat das Gericht die Beschlagnahme anzuordnen? `none`: vor 2008 (andere Fassung).
    @key 20004425/p20/t1/satz1 -/
def vbvgBeschlagnahme (tag : Datum) (dringendVerdaechtig busseZuErwarten gefaehrdet : Wertung) (antragStA : Bool)
    (erwarteteBusse gefaehrdeterBetrag : Nat) : Option Anordnung :=
  if !gilt .bgbl112_2007 tag then none
  else some (match Wertung.und (Wertung.ofBool antragStA) (Wertung.und dringendVerdaechtig (Wertung.und busseZuErwarten gefaehrdet)) with
    | .ja => if 0 < min erwarteteBusse gefaehrdeterBetrag then .anzuordnen (min erwarteteBusse gefaehrdeterBetrag)
        else .nichtNachParagraph20
    | .nein => .nichtNachParagraph20
    | .offen => .offen)

/- @nicht-modelliert 20004425/p20/t1/satz2: Verweisung auf § 115 Abs 4 bis 6 StPO. -/

/-- **Satz (§ 20):** Ohne Antrag nie; der Umfang ist höchstens der gefährdete Betrag und höchstens die Buße; vor 2008 keine Antwort. -/
theorem vbvgSicherung_faelle :
    vbvgBeschlagnahme ⟨2024, 1, 1⟩ .ja .ja .ja true 1000 400 = some (.anzuordnen 400) ∧
    vbvgBeschlagnahme ⟨2024, 1, 1⟩ .ja .ja .ja true 1000 4000 = some (.anzuordnen 1000) ∧
    vbvgBeschlagnahme ⟨2024, 1, 1⟩ .ja .ja .ja false 1000 400 = some .nichtNachParagraph20 ∧
    vbvgBeschlagnahme ⟨2024, 1, 1⟩ .ja .nein .ja true 1000 400 = some .nichtNachParagraph20 ∧
    vbvgBeschlagnahme ⟨2024, 1, 1⟩ .offen .ja .ja true 1000 400 = some .offen ∧
    vbvgBeschlagnahme ⟨2024, 1, 1⟩ .ja .ja .ja true 1000 1 = some (.anzuordnen 1) ∧
    vbvgBeschlagnahme ⟨2024, 1, 1⟩ .ja .ja .ja true 1000 0 = some .nichtNachParagraph20 ∧
    vbvgBeschlagnahme ⟨2024, 1, 1⟩ .ja .ja .ja true 0 400 = some .nichtNachParagraph20 ∧
    vbvgBeschlagnahme ⟨2007, 12, 31⟩ .ja .ja .ja true 1000 400 = none := by
  decide

end AustrianLawLean.VbVG.Sicherung
