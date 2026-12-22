import AustrianLawLean.EO.Existenzminimum

/-!
# Lohnpfändung wegen Unterhalt (§ 291b EO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. EO § 291b (`NOR40234151`); für die Formel
`EO/Existenzminimum.lean` (§ 291a, `NOR40233792`).

Zitate:
* **§ 291b Abs 1 EO:** „Bei einer Exekution wegen 1. eines gesetzlichen Unterhaltsanspruchs, 2. eines
  gesetzlichen Unterhaltsanspruchs, der auf Dritte übergegangen ist, 3. eines Anspruchs auf Ersatz von
  Aufwendungen, die der Verpflichtete auf Grund einer gesetzlichen Unterhaltspflicht selbst hätte machen
  müssen (§ 1042 ABGB), sowie wegen 4. der Prozess- und Exekutionskosten samt allen Zinsen, die durch
  die Durchsetzung eines Anspruchs nach Z 1 bis 3 entstanden sind, gilt Abs. 2.“
* **§ 291b Abs 2 EO:** „Dem Verpflichteten haben 75% des unpfändbaren Freibetrags nach § 291a zu
  verbleiben, wobei dem Verpflichteten für jene Personen, die Exekution wegen einer Forderung nach
  Abs. 1 führen, ein Unterhaltsgrund- und ein Unterhaltssteigerungsbetrag nicht gebührt.“
* **§ 291b Abs 3 EO:** „Aus dem Betrag, der sich aus dem Unterschied zwischen den unpfändbaren
  Freibeträgen bei einer Exekution wegen einer Forderung nach Abs. 1 einerseits und wegen einer sonstigen
  Forderung andererseits ergibt, sind vorweg die laufenden gesetzlichen Unterhaltsansprüche unabhängig von
  dem für sie begründeten Pfandrang verhältnismäßig nach der Höhe der laufenden monatlichen
  Unterhaltsleistung zu befriedigen. Aus dem Rest des Unterschiedsbetrags sind die übrigen in Abs. 1
  genannten Forderungen zu befriedigen.“
* **§ 291b Abs 4 EO:** „Gläubigern, die Exekution wegen einer Forderung nach Abs. 1 führen, stehen
  Zahlungen aus dem nach § 291a pfändbaren Betrag, aus dem Forderungen nach Abs. 1 und sonstige
  Forderungen rangmäßig zu befriedigen sind, nur zu, soweit ihre Forderungen aus dem in Abs. 3 genannten
  Unterschiedsbetrag nicht gedeckt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EO §291a"`, Gericht `Justiz`.
* **OGH RS0128751** (ECLI:AT:OGH0002:2013:RS0128751, EO § 291a, § 291b, IO § 206 Abs 1), im Wortlaut: »Zur Hereinbringung fälligen Unterhaltsrückstands kann auf den Differenzbetrag zwischen den
  Existenzminima nach § 291a EO und § 291b EO trotz der Exekutionssperre des § 206 Abs 1 IO Exekution
  geführt werden.«
* **OGH RS0125931** (ECLI:AT:OGH0002:2010:RS0125931), im Wortlaut: »Die Belastbarkeit des
  Unterhaltspflichtigen richtet sich nach dem Unterhaltsexistenzminimum gemäß § 291b EO, das ausnahmsweise
  in den Grenzen des § 292b EO unterschritten werden kann.«

## Befunde

* **Unterhaltsgläubiger dürfen mehr pfänden (`unterhaltsexekution_nie_weniger_pfaendbar`):** Bei gleichem
  Bezug ist bei einer Exekution wegen Unterhalt nie weniger pfändbar als bei einer gewöhnlichen
  Forderung. Die Differenz heißt hier Unterschiedsbetrag (§ 291b Abs 3).
* **Vorrang der laufenden Unterhalte (`vorweg_laufender_unterhalt`):** Aus dem Unterschiedsbetrag werden
  zuerst die laufenden Unterhaltsansprüche befriedigt (höchstens in Höhe ihrer laufenden Leistungen), erst
  der Rest geht an Rückstände und die übrigen Forderungen nach Abs 1. Nie wird mehr verteilt als der
  Unterschiedsbetrag (`verteilung_summe_hoechstens_unterschied`); die Anteile mehrerer laufender
  Unterhaltsgläubiger übersteigen zusammen den vorweg verteilten Betrag nicht
  (`anteile_summe_hoechstens_vorweg`) und einzeln nicht ihre Leistung (`anteil_hoechstens_leistung`).
* **Zahlen des Falls:** Mit den Zahlen des Falls
  (`Faelle/Lohnpfaendung.lean`): Bei 2 400 Euro netto und zwei Unterhaltspflichten sind 285 Euro für eine
  gewöhnliche Gläubigerin pfändbar, 973,95 Euro für ein Kind, das seinen Unterhalt exekutiert. Dass der
  Unterschiedsbetrag trotz Insolvenzverfahren pfändbar bleibt, ist Rechtsprechung (RS0128751), nicht
  Modell (die Exekutionssperre des § 206 Abs 1 IO gilt im Abschöpfungsverfahren, die Wirkung der
  Eröffnung steht in § 10 IO).

**Annahme (Übergangsrecht):** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.

**Annahmen:** (1) Die Personen, die Exekution wegen Unterhalts führen, zählen bei den Unterhaltsberechtigten
nicht mit (§ 291b Abs 2 Halbsatz 2); die übrigen schon. (2) Die 75 % werden auf Cent abgerundet; das spielt nur eine Rolle, wenn 75 % eines Zehn-Cent-Betrags auf
einen halben Cent fallen (`freibetrag291b_hoechstens_halber_cent`), im Fall (2 400 Euro, zwei Kinder, eines
exekutiert) geht es exakt auf. (3) Die
Aufteilung nach Abs 3 ist verhältnismäßig nach der laufenden monatlichen Unterhaltsleistung, auf Cent
abgerundet.

## Nicht modelliert

* Die Pfändbarkeit nach Abs 1 Z 2 bis 4 im Einzelnen (Zahl der Personen, Aufwandersatz), Erhöhung oder
  Herabsetzung nach § 292b EO (ausnahmsweises Unterschreiten des Unterhaltsexistenzminimums).
* Der Rang der übrigen Gläubiger nach Abs 4 und die Verteilung des nach § 291a pfändbaren Betrags auf
  gewöhnliche Gläubiger (Pfandrang).
* Der Zeitpunkt der Fälligkeit; die Aufteilung auf mehrere Unterhaltsgläubiger mit Rückständen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 291b EO, OGH RS0128751, RS0125931 | `unterhaltsexekution_nie_weniger_pfaendbar`, `unterschied_plus_gewoehnlich`, `vorweg_laufender_unterhalt`, `verteilung_summe_hoechstens_unterschied`

namespace AustrianLawLean.EO.Unterhaltsexekution

open AustrianLawLean.EO.Existenzminimum

/-- Unpfändbarer Freibetrag bei einer Exekution wegen Unterhalt (§ 291b Abs 2): 75 % des Freibetrags
    nach § 291a, gerechnet mit den `n - k` Unterhaltsberechtigten, die nicht selbst Exekution führen.
    `n` sind alle Personen, denen der Verpflichtete gesetzlichen Unterhalt gewährt, `k` die davon, die
    Exekution wegen einer Forderung nach § 291b Abs 1 führen. -/
def freibetrag291b (z : Zeitraum) (r : Nat) (s : Bool) (n k bg : Nat) : Nat :=
  freibetrag z r s (n - k) bg * 75 / 100

/-- Pfändbarer Betrag bei einer Exekution wegen Unterhalt (§ 291b Abs 2). -/
def pfaendbar291b (z : Zeitraum) (r : Nat) (s : Bool) (n k bg : Nat) : Nat :=
  bg - freibetrag291b z r s n k bg

/-- Unterschiedsbetrag nach § 291b Abs 3: Unterschied zwischen dem pfändbaren Betrag bei einer
    Exekution wegen Unterhalt und dem bei einer sonstigen Forderung (§ 291a mit allen `n` Personen). -/
def unterschiedsbetrag (z : Zeitraum) (r : Nat) (s : Bool) (n k bg : Nat) : Nat :=
  pfaendbar291b z r s n k bg - pfaendbar z r s n bg

/-- Aufteilung des Unterschiedsbetrags nach § 291b Abs 3. -/
structure Verteilung where
  /-- Vorweg an die laufenden gesetzlichen Unterhaltsansprüche. -/
  laufend : Nat
  /-- Aus dem Rest an die übrigen Forderungen nach Abs 1 (Rückstände, Kosten). -/
  uebrige : Nat
  deriving DecidableEq, Repr

/-- Verteilung des Unterschiedsbetrags `u` (§ 291b Abs 3): vorweg die laufenden Unterhaltsansprüche
    (Summe der laufenden monatlichen Leistungen `l`), höchstens aber `l`; aus dem Rest die übrigen
    Forderungen nach Abs 1 (Summe `f`), höchstens `f`. -/
def verteile (u l f : Nat) : Verteilung :=
  { laufend := min u l, uebrige := min (u - min u l) f }

/-- Anteil eines einzelnen Unterhaltsgläubigers am vorweg verteilten Betrag, verhältnismäßig nach der
    Höhe seiner laufenden monatlichen Unterhaltsleistung `m` im Verhältnis zur Summe `l` (§ 291b
    Abs 3 Satz 1), auf Cent abgerundet. -/
def anteilLaufend (u l m : Nat) : Nat := (verteile u l 0).laufend * m / l

/-- Rundung beim Freibetrag nach § 291b: Der Freibetrag nach § 291a ist stets ein Vielfaches von 10
    Cent, 75 % davon fallen daher auf ganze oder halbe Cent. Abgerundet wird höchstens ein halber Cent
    (`freibetrag291b` rundet auf Cent ab). -/
theorem freibetrag291b_hoechstens_halber_cent (z : Zeitraum) (r : Nat) (s : Bool) (m gesamt abzuege : Nat) :
    freibetrag z r s m (berechnungsgrundlage z gesamt abzuege) * 75 % 100 = 0 ∨
    freibetrag z r s m (berechnungsgrundlage z gesamt abzuege) * 75 % 100 = 50 := by
  have h := freibetrag_vielfaches_von_10_cent z r s m gesamt abzuege
  omega

/-- Hilfssatz: Das Existenzminimum bei Unterhaltsexekution ist nie größer als das allgemeine. -/
theorem freibetrag291b_le (z : Zeitraum) (r : Nat) (s : Bool) (n k bg : Nat) :
    freibetrag291b z r s n k bg ≤ freibetrag z r s n bg := by
  unfold freibetrag291b
  have h1 := freibetrag_waechst_mit_unterhaltspflichten z r s bg (Nat.sub_le n k)
  omega

/-- Befund: Unterhaltsgläubiger dürfen mehr pfänden. Bei gleichem Bezug, gleicher Zahl der
    Unterhaltspflichten und gleichen Voraussetzungen ist bei einer Exekution wegen Unterhalt (§ 291b)
    nie weniger pfändbar als bei einer gewöhnlichen Forderung (§ 291a). -/
theorem unterhaltsexekution_nie_weniger_pfaendbar (z : Zeitraum) (r : Nat) (s : Bool)
    (n k bg : Nat) : pfaendbar z r s n bg ≤ pfaendbar291b z r s n k bg := by
  unfold pfaendbar pfaendbar291b
  have h1 := freibetrag291b_le z r s n k bg
  have h2 := freibetrag_le z r s n bg
  omega

/-- Befund: Der Unterschiedsbetrag und der gewöhnlich pfändbare Betrag ergeben zusammen den bei einer
    Exekution wegen Unterhalt pfändbaren Betrag (nichts geht verloren, nichts wird doppelt gezählt). -/
theorem unterschied_plus_gewoehnlich (z : Zeitraum) (r : Nat) (s : Bool) (n k bg : Nat) :
    unterschiedsbetrag z r s n k bg + pfaendbar z r s n bg = pfaendbar291b z r s n k bg := by
  have := unterhaltsexekution_nie_weniger_pfaendbar z r s n k bg
  unfold unterschiedsbetrag
  omega

/-- Befund (§ 291b Abs 3): Vorweg die laufenden Unterhaltsansprüche. Reicht der Unterschiedsbetrag
    nicht für alle laufenden Unterhalte (`u ≤ l`), so bleibt für die übrigen Forderungen nach Abs 1
    nichts; reicht er mehr als aus, so werden die laufenden Unterhalte voll gedeckt. -/
theorem vorweg_laufender_unterhalt (u l f : Nat) :
    (u ≤ l → (verteile u l f).laufend = u ∧ (verteile u l f).uebrige = 0) ∧
    (l ≤ u → (verteile u l f).laufend = l) := by
  unfold verteile
  refine ⟨fun h => ?_, fun h => ?_⟩ <;> simp <;> omega

/-- Befund: Es wird nie mehr verteilt als der Unterschiedsbetrag, nie mehr als die laufenden
    Unterhalte vorweg und nie mehr als die übrigen Forderungen aus dem Rest. -/
theorem verteilung_summe_hoechstens_unterschied (u l f : Nat) :
    (verteile u l f).laufend + (verteile u l f).uebrige ≤ u ∧
    (verteile u l f).laufend ≤ l ∧ (verteile u l f).uebrige ≤ f := by
  unfold verteile
  simp
  omega

/-- Hilfssatz: Die Summe der abgerundeten Anteile `x * m / l` ist höchstens `x * (Summe der m) / l`. -/
theorem summe_anteile_le (x l : Nat) (ms : List Nat) :
    (ms.map (fun m => x * m / l)).sum ≤ x * ms.sum / l := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 : x * m / l + x * ms.sum / l ≤ (x * m + x * ms.sum) / l := Nat.div_add_div_le_add_div
    have h2 : x * (m + ms.sum) = x * m + x * ms.sum := Nat.mul_add _ _ _
    rw [h2]
    omega

/-- Befund: Die Anteile aller laufenden Unterhaltsgläubiger (mit den Leistungen `ms`, zusammen `l`)
    übersteigen zusammen den vorweg verteilten Betrag nicht. -/
theorem anteile_summe_hoechstens_vorweg (u : Nat) (ms : List Nat) :
    (ms.map (fun m => anteilLaufend u ms.sum m)).sum ≤ (verteile u ms.sum 0).laufend := by
  unfold anteilLaufend
  have h := summe_anteile_le (verteile u ms.sum 0).laufend ms.sum ms
  have h2 : (verteile u ms.sum 0).laufend * ms.sum / ms.sum ≤ (verteile u ms.sum 0).laufend := by
    rcases Nat.eq_zero_or_pos ms.sum with h0 | h0
    · rw [h0]; simp
    · rw [Nat.mul_div_cancel _ h0]; exact Nat.le_refl _
  omega

/-- Befund: Der Anteil eines einzelnen laufenden Unterhaltsgläubigers übersteigt seine laufende
    monatliche Leistung nicht: Der Anteil eines Gläubigers mit der Leistung `m ≤ l` ist höchstens `m`. -/
theorem anteil_hoechstens_leistung (u l m : Nat) (h : m ≤ l) : anteilLaufend u l m ≤ m := by
  unfold anteilLaufend verteile
  simp only
  by_cases hl : l = 0
  · subst hl; simp
  · apply Nat.div_le_of_le_mul
    have h1 : min u l ≤ l := Nat.min_le_right u l
    exact Nat.le_trans (Nat.mul_le_mul_right m h1) (by simp)

/-! ### Beispiele (Monat, Richtsatz 2026, Cent) -/

/-- Nettolohn 2 400 Euro, zwei Unterhaltspflichten, 13. und 14. Monatsbezug: gewöhnliche Gläubigerin
    285 Euro pfändbar; ein Kind mit Unterhaltsexekution: Freibetrag 75 % von 1 901,40 Euro (Grundbetrag
    1 569 Euro plus 40 % des Mehrbetrags von 831 Euro), also 1 426,05 Euro, pfändbar 973,95 Euro; der Unterschiedsbetrag ist 688,95 Euro. Bei 400 Euro laufendem
    Unterhalt gehen davon vorweg 400 Euro an das Kind, der Rest von 288,95 Euro an Rückstände. -/
example :
    pfaendbar .monat richtsatz2026 true 2 240000 = 28500 ∧
    freibetrag291b .monat richtsatz2026 true 2 1 240000 = 142605 ∧
    pfaendbar291b .monat richtsatz2026 true 2 1 240000 = 97395 ∧
    unterschiedsbetrag .monat richtsatz2026 true 2 1 240000 = 68895 ∧
    verteile 68895 40000 100000 = { laufend := 40000, uebrige := 28895 } ∧
    verteile 30000 40000 100000 = { laufend := 30000, uebrige := 0 } := by
  decide

end AustrianLawLean.EO.Unterhaltsexekution
