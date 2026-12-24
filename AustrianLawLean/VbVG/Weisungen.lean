import AustrianLawLean.Grundlagen.Wertung

/-!
# Weisungen an den Verband (§ 8 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 8
(`NOR40071339`).

Zitate:
* **§ 8 VbVG:**
  * § 8 Abs 1 VbVG: „Wird einem Verband die Verbandsgeldbuße ganz oder zum Teil bedingt nachgesehen, so kann ihm das Gericht Weisungen erteilen.“
  * § 8 Abs 2 VbVG: „Dem Verband ist als Weisung aufzutragen, den aus der Tat entstandenen Schaden nach Kräften gutzumachen, soweit dies noch nicht erfolgt ist.“
  * § 8 Abs 3 VbVG: „Im Übrigen können dem Verband mit dessen Zustimmung als Weisungen technische, organisatorische oder personelle Maßnahmen aufgetragen werden, um der Begehung weiterer Taten, für die der Verband verantwortlich ist (§ 3), entgegenzuwirken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Rechtssätze zu § 8 VbVG: 0 Treffer. Ob und in welcher Höhe die Buße bedingt nachgesehen wird,
regeln §§ 6 und 7 (`VbVG.Geldbusse`).

## Spannungen

* **Verhältnis der Absätze.** Abs 1 spricht allgemein von Weisungen; Abs 3 beginnt mit „Im Übrigen“ und nennt technische,
  organisatorische und personelle Maßnahmen mit Zustimmung. Ob andere Weisungsinhalte zulässig sind, sagt der Wortlaut nicht;
  `vbvgWeisungZulaessig` gibt dafür `offen`.
* **Abs 2 und Abs 1.** Abs 2 nennt die bedingte Nachsicht nicht. Als Weisung steht er im Zusammenhang des Abs 1; angenommen wird, dass
  die Pflichtweisung nur bei bedingter Nachsicht erteilt wird.

**Annahmen:** „ganz oder zum Teil bedingt nachgesehen“ ist eine Eingabe (Entscheidung nach §§ 6, 7). Die Schadenshöhe und das schon
Gutgemachte sind Beträge in Cent.

## Nicht modelliert

Die Art und Dauer der Befolgung; die Folgen der Nichtbefolgung stehen in § 9 (`VbVG.Widerruf`), die Überwachung in § 26.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 VbVG (Weisungen bei bedingter Nachsicht) | `vbvgWeisung_pflichtrest`

namespace AustrianLawLean.VbVG.Weisungen

open Grundlagen.Wertung

/-- Die Arten von Maßnahmen, die Abs 3 nennt. -/
inductive Massnahmeart where
  | technisch
  | organisatorisch
  | personell
  deriving DecidableEq, Repr

/-- Der Inhalt einer in Aussicht genommenen Weisung. -/
inductive Inhalt where
  /-- Abs 2: den aus der Tat entstandenen Schaden gutmachen. -/
  | schadensgutmachung
  /-- Abs 3: Maßnahme mit Zustimmung; `dientPraevention`: soll weiteren Taten entgegenwirken (Wertung). -/
  | massnahme (art : Massnahmeart) (zustimmung : Bool) (dientPraevention : Wertung)
  /-- Ein anderer Inhalt, den § 8 nicht nennt. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 8: Darf das Gericht dem Verband diese Weisung erteilen? `bedingtNachgesehen`: die Buße ist ganz oder zum Teil bedingt
    nachgesehen (Abs 1); ohne das gibt § 8 keine Befugnis.
    @key 20004425/p8/abs1, 20004425/p8/abs3 -/
def vbvgWeisungZulaessig (bedingtNachgesehen : Bool) : Inhalt → Wertung
  | .schadensgutmachung => Wertung.ofBool bedingtNachgesehen
  | .massnahme _ zustimmung dient => Wertung.und (Wertung.ofBool (bedingtNachgesehen && zustimmung)) dient
  | .sonstiges => if bedingtNachgesehen then .offen else .nein

/-- § 8 Abs 2: Der Teil des Schadens, für den die Weisung zur Gutmachung nach Kräften zu erteilen ist. `none`: keine
    Pflichtweisung (keine bedingte Nachsicht oder nichts mehr offen).
    @key 20004425/p8/abs2 -/
def vbvgWeisung_pflichtrest (bedingtNachgesehen : Bool) (schaden gutgemacht : Nat) : Option Nat :=
  if bedingtNachgesehen ∧ gutgemacht < schaden then some (schaden - gutgemacht) else none

/-- **Satz (Abs 2):** Pflichtweisung genau über den Rest; bei vollem Ersatz, ohne Schaden und ohne Nachsicht keine. -/
theorem vbvgWeisung_pflichtrest_faelle :
    vbvgWeisung_pflichtrest true 1000 400 = some 600 ∧ vbvgWeisung_pflichtrest true 1000 1000 = none ∧
    vbvgWeisung_pflichtrest true 0 0 = none ∧ vbvgWeisung_pflichtrest false 1000 0 = none := by
  decide

/-- **Satz (Abs 3):** Ohne Zustimmung keine Maßnahme; mit Zustimmung entscheidet der Präventionszweck; ohne bedingte Nachsicht
    gibt es keine Weisung nach § 8. -/
theorem vbvgWeisung_massnahmen (art : Massnahmeart) (w : Wertung) :
    vbvgWeisungZulaessig true (.massnahme art false w) = .nein ∧
    vbvgWeisungZulaessig true (.massnahme art true .ja) = .ja ∧
    vbvgWeisungZulaessig false (.massnahme art true .ja) = .nein ∧
    vbvgWeisungZulaessig true .sonstiges = .offen ∧ vbvgWeisungZulaessig false .sonstiges = .nein ∧ vbvgWeisungZulaessig false .schadensgutmachung = .nein := by
  cases art <;> cases w <;> decide

end AustrianLawLean.VbVG.Weisungen
