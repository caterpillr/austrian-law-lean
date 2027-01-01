import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Wald- und Weideservituten-Landesgesetz 1980: Übertragung auf Trennstücke (§ 3 Abs 2)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Wald- und Weideservituten-Landesgesetz 1980 – NÖ WWSG,
Gesetzesnummer `20000590`: § 3 (`LNO40004343`), seit 1. Jänner 2015.

## Geltungsbeginn

`genehmigung` gibt vor dem 1. Jänner 2015 `offen` (frühere Fassung nicht gelesen).

Zitate:
* **§ 3 Abs 2 Satz 1 und 2 NÖ WWSG:** „Wenn in Hinkunft eine berechtigte Liegenschaft geteilt wird, ist in der Teilungsurkunde auch
  eine Bestimmung über die Nutzungsrechte … zu treffen, welche zu ihrer Gültigkeit der Genehmigung der Agrarbehörde bedarf. Ohne diese
  Genehmigung darf die Teilung der Liegenschaft im Grundbuch nicht durchgeführt werden.“
* **§ 3 Abs 2 letzter Satz und Z 1 bis 3 NÖ WWSG:** „Keine Genehmigung ist für die Abschreibung von Grundflächen erforderlich, wenn
  1. sie im Grundbuch nicht als Bauflächen ersichtlich gemacht sind,
  2. ihr Flächenausmaß weder 2000 m 2 noch ein Fünftel der Gesamtfläche der berechtigten Liegenschaft übersteigt und
  3. keine Nutzungsrechte mitübertragen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche nach dem Gesetzestitel Wald- und Weideservituten-Landesgesetz in Vwgh, Lvwg und Vfgh: kein Rechtssatz zu diesem
Gesetz gefunden (Stand 1. Jänner 2027). Nach einzelnen Paragraphen nicht abgefragt: das ist offen.

## Annahmen

* Die Zählweise der Flächen: die Fläche der Abschreibung und die Gesamtfläche der berechtigten Liegenschaft sind in
  Quadratmetern, beide aus demselben Grundbuchstand.
* ‚Teilung der berechtigten Liegenschaft‘ ist eine Tatsache, die der Teilungsplan zeigt; ob eine Teilung unter § 3 Abs 2 fällt,
  ist eine Eingabe.

## Lesarten

1. Die drei Voraussetzungen der Befreiung stehen mit „und“ (Z 1, Z 2, Z 3). Fehlt eine, gilt die Befreiung nicht, und die
   Genehmigung ist erforderlich.
2. Erfüllt eine Abschreibung die drei Voraussetzungen, ist die Genehmigung nicht erforderlich. Das sagt der Text ausdrücklich; ob
   andere Rechte (etwa § 4 Abs 3) eine Genehmigung verlangen, sagt dieses Modul nicht.
3. Ist keine Teilung einer berechtigten Liegenschaft, greift § 3 Abs 2 nicht: das Ergebnis ist `offen` (nicht „nein“).

## Nicht modelliert

* § 3 Abs 1 (Anspruch auf Übertragung eines „verhältnismäßigen Teiles“ gegen Ersatz des gemeinen Wertes; „bei wirtschaftlicher
  Zweckmäßigkeit“ ist eine Wertung).
* § 3 Abs 2 Satz 3 (Versagungsgründe nach § 4 Abs 3: Eingabe, nicht gerechnet; das Modell sagt nur, ob die Genehmigung erforderlich
  ist, nicht, ob sie erteilt wird).
* § 3 Abs 3 (Teilung des verpflichteten Gutes; Genehmigung bei Änderung der Ausübung, Versagung bei gefährdeter Deckung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 NÖ WWSG (Übertragung auf Trennstücke, Genehmigung bei Abschreibung von Grundflächen) | `grenze_2000_m2`, `grenze_ein_fuenftel`, `bauflaeche_braucht_genehmigung`

namespace AustrianLawLean.NOeWWSG.Teilung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Abschreibung einer Grundfläche von einer berechtigten Liegenschaft. Alle Angaben sind Tatsachen aus dem Grundbuch und
    dem Teilungsplan; `flaecheM2` und `gesamtM2` in Quadratmetern. Keine Voreinstellung. -/
structure Abschreibung where
  /-- Im Grundbuch als Bauflächen ersichtlich gemacht (§ 3 Abs 2 Z 1). -/
  bauflaeche : Bool
  /-- Flächenausmaß der abgeschriebenen Grundfläche in m2 (§ 3 Abs 2 Z 2). -/
  flaecheM2 : Nat
  /-- Gesamtfläche der berechtigten Liegenschaft in m2 (§ 3 Abs 2 Z 2). -/
  gesamtM2 : Nat
  /-- Mit der Abschreibung werden Nutzungsrechte mitübertragen (§ 3 Abs 2 Z 3). -/
  nutzungsrechteMit : Bool
  deriving Repr, DecidableEq

/-- Die Befreiung von der Genehmigung: alle drei Voraussetzungen zugleich. @key p3/abs2
    Die Grenzen: „2000 m2 … übersteigt“ heißt `flaecheM2 ≤ 2000`, „ein Fünftel der Gesamtfläche … übersteigt“ heißt
    `5 * flaecheM2 ≤ gesamtM2`. -/
def befreit (a : Abschreibung) : Bool :=
  !a.bauflaeche && decide (a.flaecheM2 ≤ 2000) && decide (5 * a.flaecheM2 ≤ a.gesamtM2) && !a.nutzungsrechteMit

/-- Ist die Genehmigung der Agrarbehörde erforderlich? @key p3/abs2
    Vor dem 1. Jänner 2015 `offen`. Ist die Teilung keine Teilung einer berechtigten Liegenschaft, greift § 3 Abs 2 nicht:
    `offen`. Ist sie es und die Abschreibung befreit, `nein`; sonst `ja`. Ob die Genehmigung erteilt wird, entscheidet dieses
    Modul nicht.
    @nicht-modelliert p3/abs1: Anspruch auf Übertragung eines verhältnismäßigen Teiles gegen Ersatz des gemeinen Wertes, wirtschaftliche Zweckmäßigkeit ist eine Wertung.
    @nicht-modelliert p3/abs3: Teilung des verpflichteten Gutes und Änderung der Ausübung nur mit Genehmigung; Versagung bei gefährdeter Deckung ist eine Wertung. -/
def genehmigung (stichtag : Datum) (teilungBerechtigt : Wertung) (a : Abschreibung) : Wertung :=
  if Datum.lt stichtag ⟨2015, 1, 1⟩ then .offen
  else match teilungBerechtigt with
    | .ja =>
      if a.flaecheM2 = 0 ∨ a.gesamtM2 < a.flaecheM2 then .offen
      else if befreit a then .nein else .ja
    | .nein => .offen
    | .offen => .offen

/-- Grenze der Fläche: 2 000 m2 sind noch befreit, 2 001 m2 nicht (beidseitig, § 3 Abs 2 Z 2). -/
theorem grenze_2000_m2 :
    befreit ⟨false, 2000, 10000, false⟩ = true ∧ befreit ⟨false, 2001, 10000, false⟩ = false := by
  decide

/-- Grenze des Fünftels: 1 999 m2 von 9 995 m2 sind genau ein Fünftel und befreit; von 9 994 m2 ist es mehr als ein Fünftel. -/
theorem grenze_ein_fuenftel :
    befreit ⟨false, 1999, 9995, false⟩ = true ∧ befreit ⟨false, 1999, 9994, false⟩ = false := by
  decide

/-- Eine Bauflächen-Eintragung nimmt die Befreiung weg, auch bei kleiner Fläche (§ 3 Abs 2 Z 1). -/
theorem bauflaeche_braucht_genehmigung :
    genehmigung ⟨2027, 1, 2⟩ .ja ⟨true, 100, 10000, false⟩ = .ja := by
  decide

/-- Eine Fläche über 2 000 m2 ist nie befreit, auch wenn sie höchstens ein Fünftel ist (§ 3 Abs 2 Z 2). -/
theorem flaeche_ueber_2000 (a : Abschreibung) (h : 2000 < a.flaecheM2) : befreit a = false := by
  unfold befreit
  rw [decide_eq_false (by omega : ¬ a.flaecheM2 ≤ 2000)]
  simp

/-- Nutzungsrechte, die mitübertragen werden, nehmen die Befreiung weg (§ 3 Abs 2 Z 3). -/
theorem nutzungsrechte_mit_nie_befreit (a : Abschreibung) (h : a.nutzungsrechteMit = true) : befreit a = false := by
  unfold befreit
  rw [h]
  simp

/-- Beispiel: Genehmigung ist nicht erforderlich (befreit, Teilung der berechtigten Liegenschaft). -/
example : genehmigung ⟨2027, 1, 2⟩ .ja ⟨false, 1500, 9000, false⟩ = .nein := by decide

/-- Beispiel: Ist nicht klar, ob eine berechtigte Liegenschaft geteilt wird, bleibt es offen. -/
example : genehmigung ⟨2027, 1, 2⟩ .offen ⟨false, 1500, 9000, false⟩ = .offen := by decide

/-- Beispiel: Vor dem Geltungsbeginn ist nichts gesagt. -/
example : genehmigung ⟨2014, 12, 31⟩ .ja ⟨true, 100, 10000, false⟩ = .offen := by decide

/-- Eine Abschreibung ohne Fläche oder größer als die Liegenschaft ist keine gültige Angabe. -/
theorem noewwsg_unmoegliche_flaeche_offen :
    genehmigung ⟨2027, 1, 2⟩ .ja ⟨false, 0, 0, false⟩ = .offen ∧ genehmigung ⟨2027, 1, 2⟩ .ja ⟨false, 100, 50, false⟩ = .offen := by
  decide

/-! ## Grenzfälle -/

example : genehmigung ⟨2015, 1, 1⟩ .ja ⟨false, 1000, 10000, false⟩ = .nein ∧
    genehmigung ⟨2027, 1, 2⟩ .ja ⟨false, 2000, 2000, false⟩ = .ja ∧
    genehmigung ⟨2027, 1, 2⟩ .nein ⟨false, 1000, 10000, false⟩ = .offen := by decide +kernel

end AustrianLawLean.NOeWWSG.Teilung
