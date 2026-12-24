import AustrianLawLean.Grundlagen.Wertung

/-!
# Verfolgungsermessen (§ 18 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 18
(`NOR40071349`).

Zitate:
* **§ 18 VbVG:**
  * § 18 Abs 1 Satz 1 VbVG: „Die Staatsanwaltschaft kann von der Verfolgung eines Verbandes absehen oder zurücktreten, wenn in Abwägung der Schwere der Tat, des Gewichts der Pflichtverletzung oder des Sorgfaltsverstoßes, der Folgen der Tat, des Verhaltens des Verbandes nach der Tat, der zu erwartenden Höhe einer über den Verband zu verhängenden Geldbuße sowie allfälliger bereits eingetretener oder unmittelbar absehbarer rechtlicher Nachteile des Verbandes oder seiner Eigentümer aus der Tat eine Verfolgung und Sanktionierung verzichtbar erscheint.“
  * § 18 Abs 1 Satz 2 VbVG: „Dies ist insbesondere der Fall, wenn Ermittlungen oder Verfolgungsanträge mit einem beträchtlichen Aufwand verbunden wären, der offenkundig außer Verhältnis zur Bedeutung der Sache oder zu den im Fall einer Verurteilung zu erwartenden Sanktionen stünde.“
  * § 18 Abs 2 Satz 1 VbVG: „Von der Verfolgung darf jedoch nicht abgesehen oder zurückgetreten werden, wenn diese“
  * § 18 Abs 2 Z 1 VbVG: „wegen einer vom Verband ausgehenden Gefahr der Begehung einer Tat mit schweren Folgen, für die der Verband verantwortlich sein könnte,“
  * § 18 Abs 2 Z 2 VbVG: „um der Begehung von Taten im Rahmen der Tätigkeit anderer Verbände entgegenzuwirken, oder“
  * § 18 Abs 2 Z 3 VbVG: „sonst wegen besonderen öffentlichen Interesses“
  * § 18 Abs 2 Schlussteil VbVG: „geboten erscheint.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Rechtssätze zu § 18 VbVG: 0 Treffer.

## Befunde

* **Befund:** Auch ein unverhältnismäßiger Ermittlungsaufwand erlaubt kein Absehen, wenn die Verfolgung aus einem der drei Gründe des
  Abs 2 geboten ist (`vbvgAbsehen_verbot`).
* **Befund:** Ob der Aufwand unverhältnismäßig ist, ist selbst eine Bewertung; ist sie offen, bleibt das Ergebnis offen
  (`vbvgAbsehen_faelle`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Verhältnis zu § 19.** § 19 (Rücktritt nach Leistung oder Auflagen) ist eine andere Erledigung (`VbVG.Ruecktritt`); § 18 verlangt keine
  Leistung. Keine Funktion beantwortet beides.
* **Abs 2 Schlussteil.** „geboten erscheint“ gilt für alle drei Ziffern.

**Annahmen:** Die Abwägung nach Abs 1, der unverhältnismäßige Aufwand und die drei Gründe nach Abs 2 sind Wertungen.

## Nicht modelliert

Die Abwägung selbst; die Einstellung nach der StPO; Rechtsbehelfe gegen die Entscheidung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 VbVG (Absehen von der Verfolgung) | `vbvgAbsehen_verbot`

namespace AustrianLawLean.VbVG.Verfolgungsermessen

open Grundlagen.Wertung

/-- Die Gründe des Abs 2, je die Wertung, ob die Verfolgung deshalb geboten erscheint. -/
structure Gruende where
  /-- Z 1: vom Verband ausgehende Gefahr einer Tat mit schweren Folgen. -/
  gefahr : Wertung
  /-- Z 2: um Taten im Rahmen der Tätigkeit anderer Verbände entgegenzuwirken. -/
  andereVerbaende : Wertung
  /-- Z 3: sonst wegen besonderen öffentlichen Interesses. -/
  oeffentlichesInteresse : Wertung
  deriving DecidableEq, Repr

/-- Abs 1: Erscheint die Verfolgung und Sanktionierung verzichtbar? `abwaegung`: Ergebnis der Abwägung nach Satz 1; `aufwandUnverhaeltnis`:
    Ermittlungen oder Verfolgungsanträge wären mit beträchtlichem Aufwand verbunden, der offenkundig außer Verhältnis steht (Satz 2:
    „insbesondere“; Wertung).
    @key 20004425/p18/abs1/satz1, 20004425/p18/abs1/satz2 -/
def vbvgVerzichtbar (abwaegung aufwandUnverhaeltnis : Wertung) : Wertung :=
  Wertung.oder aufwandUnverhaeltnis abwaegung

/-- Abs 2: Ist die Verfolgung wegen eines der Gründe geboten?
    @key 20004425/p18/abs2/satz1, 20004425/p18/abs2/z1, 20004425/p18/abs2/z2, 20004425/p18/abs2/z3, 20004425/p18/abs2/s1 -/
def vbvgGeboten (g : Gruende) : Wertung := Wertung.oder g.gefahr (Wertung.oder g.andereVerbaende g.oeffentlichesInteresse)

/-- § 18: Darf die Staatsanwaltschaft von der Verfolgung absehen oder zurücktreten (Ermessen)? -/
def vbvgAbsehenZulaessig (abwaegung aufwandUnverhaeltnis : Wertung) (g : Gruende) : Wertung :=
  Wertung.und (vbvgVerzichtbar abwaegung aufwandUnverhaeltnis) (Wertung.nicht (vbvgGeboten g))

/-- **Satz (Abs 2):** Ein gebotener Grund sperrt das Absehen auch dann, wenn der Aufwand außer Verhältnis steht. -/
theorem vbvgAbsehen_verbot (abwaegung w₂ w₃ aufwand : Wertung) :
    vbvgAbsehenZulaessig abwaegung aufwand ⟨.ja, w₂, w₃⟩ = .nein := by
  cases abwaegung <;> cases w₂ <;> cases w₃ <;> cases aufwand <;> decide

/-- **Satz:** Ohne Gründe entscheidet die Abwägung oder der Aufwand; offene Gründe und offener Aufwand halten das Ergebnis offen. -/
theorem vbvgAbsehen_faelle :
    vbvgAbsehenZulaessig .ja .nein ⟨.nein, .nein, .nein⟩ = .ja ∧ vbvgAbsehenZulaessig .nein .nein ⟨.nein, .nein, .nein⟩ = .nein ∧
    vbvgAbsehenZulaessig .nein .ja ⟨.nein, .nein, .nein⟩ = .ja ∧ vbvgAbsehenZulaessig .offen .nein ⟨.nein, .nein, .nein⟩ = .offen ∧
    vbvgAbsehenZulaessig .nein .offen ⟨.nein, .nein, .nein⟩ = .offen ∧ vbvgAbsehenZulaessig .ja .nein ⟨.nein, .offen, .nein⟩ = .offen ∧
    vbvgAbsehenZulaessig .ja .nein ⟨.nein, .nein, .ja⟩ = .nein := by
  decide

end AustrianLawLean.VbVG.Verfolgungsermessen
