/-!
# Burgenland: Jahresfischereikarte ab 14 (§ 26 Bgld. FischG 2022)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Burgenländisches Fischereigesetz 2022 (Gesetzesnummer `20001350`):
§ 26 (`LBG40024442`).

* **§ 26 Abs 2:** „Voraussetzung für das Erlangen einer Jahresfischereikarte ist 1. die Vollendung des 14. Lebensjahres, 2. der Nachweis
  der fischereilichen Eignung gemäß § 29, 3. das Nichtvorliegen eines Verweigerungs- oder Entziehungsgrundes gemäß § 28.“

## Nicht modelliert

* @nicht-modelliert 20001350/p26/abs1: Zuständigkeit und Beilagen beim Antrag
* @nicht-modelliert 20001350/p26/abs2/satz1: Gültigkeit der Karte durch die jährliche Abgabe (keine Altersgrenze)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 Bgld. FischG 2022, Jahresfischereikarte | `karte_unter_vierzehn`

namespace AustrianLawLean.BgldFischG.Fischerkarte

/-- § 26 Abs 2: die drei Voraussetzungen der Jahresfischereikarte; `eignung` (§ 29) und `hindernis` (§ 28) sind Tatsachen.
@key 20001350/p26/abs2 -/
def karteMoeglich (alter : Nat) (eignung hindernis : Bool) : Bool :=
  decide (14 ≤ alter) && eignung && !hindernis

/-- Unter 14 gibt es die Karte nicht. -/
theorem karte_unter_vierzehn (n : Nat) (h : n < 14) (e v : Bool) : karteMoeglich n e v = false := by
  have h14 : ¬ 14 ≤ n := by omega
  simp [karteMoeglich, h14]

end AustrianLawLean.BgldFischG.Fischerkarte
