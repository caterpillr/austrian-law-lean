import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Straßengesetz 2017: Verwaltungsstrafen (§ 72)

Fassung: RIS, Landesrecht Kärnten, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. Geltendes Dokument: § 72 `LKT40011405`
(gültig ab 10. 3. 2017).
Zitate (RIS, Landesrecht Kärnten, Gesetzesnummer 20000303):
* **§ 72 Abs 1:** „Sofern die Tat nicht nach anderen Verwaltungsstrafbestimmungen mit höherer Strafe bedroht ist, werden von der Bezirksverwaltungsbehörde als Verwaltungsübertretungen mit Geldstrafe bis 500 Euro bestraft: a) jede Zuwiderhandlung gegen die Bestimmungen der §§ 1 Abs. 2, 31 Abs. 1, 34 Abs. 3, 45, 47 bis 56 dieses Gesetzes und der hierzu erlassenen Durchführungsverordnungen oder der auf Grund der §§ 47 bis 56 getroffenen behördlichen Anordnungen; b) jede Behinderung des Gemeingebrauchs einer öffentlichen Straße;“
* **§ 72 Abs 1 lit c:** „jede vorsätzliche, wenn auch nur versuchte, sowie jede durch Mangel pflichtgemäßer Aufmerk-samkeit verursachte Beschädigung oder Verunreinigung öffentlicher Straßen, sofern nicht bei einer durch Mangel an pflichtgemäßer Aufmerksamkeit verursachten Beschädigung oder Verun-reinigung die nächste Polizeiinspektion oder die nächste Dienststelle der Straßenverwaltung hiervon unter Bekanntgabe der Identität des Verursachers ohne unnötigen Aufschub verständigt worden ist.“
* **§ 72 Abs 2:** „Ersatzfreiheitsstrafen werden nicht verhängt.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026: `LStG Krnt 2017` § 72, je 0 Treffer; ebenso `K-StrG 2017` § 72. OGH, VfGH und Entscheidungstexte nicht abgefragt.

## Geltungsbeginn

`hoechststrafeCent` sagt `none` für eine Tat vor dem 10. 3. 2017; das RIS führt keine frühere Fassung des § 72, eine Tat vor dem 10. 3. 2017
steht unter dem früheren Straßengesetz.

## Befunde

* **Anders als in den anderen drei Ländern gibt es keine Ersatzfreiheitsstrafe.** (Ausgewiesen: `ersatzfreiheitsstrafeTage` ist diese Zahl.)
* **Die Strafbestimmung tritt hinter eine strengere zurück (`ktnstrg_strengere_strafe_geht_vor`).**

## Nicht modelliert

* Der Vorrang der Gerichte (§ 22 Abs 1 VStG): Vorausgesetzt ist, dass die Tat keine gerichtlich strafbare Handlung bildet; eine
  vorsätzliche Sachbeschädigung kann nach dem StGB strafbar sein, was die Funktionen nicht prüfen.
* @nicht-modelliert 20000303/p72/abs3: Entscheidung über privatrechtliche Ansprüche, in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* § 72 Abs 3 (Entscheidung über privatrechtliche Ansprüche im Straferkenntnis); Verschulden nach § 5 VStG, Verjährung nach § 31 VStG; die Verweise auf §§ 1 Abs 2, 31 Abs 1, 34 Abs 3 und 45 sind als Paragraphennummern übernommen, ihr Inhalt ist nicht modelliert.
-/

-- Modultabelle: § 72 Kärntner Straßengesetz 2017 (Verwaltungsstrafen bis 500 Euro, keine Ersatzfreiheitsstrafe, Subsidiarität) | `ktnstrg_strengere_strafe_geht_vor`, `fahrlaessige_meldung_straflos`

namespace AustrianLawLean.KtnStrG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Tag gilt die modellierte Fassung (10. 3. 2017, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2017, 3, 10⟩

/-- Die Tatbestände des § 72 Abs 1. -/
inductive Tat where
  /-- lit a: Zuwiderhandlung gegen Paragraph `paragraph`, Absatz `absatz`. -/
  | zuwiderhandlung (paragraph absatz : Nat)
  /-- lit b: Behinderung des Gemeingebrauchs einer öffentlichen Straße. -/
  | behinderungGemeingebrauch
  /-- lit c: Beschädigung oder Verunreinigung; `vorsaetzlich` (auch versucht), sonst fahrlässig; `verstaendigt`: unverzüglich unter Bekanntgabe der Identität gemeldet. -/
  | beschaedigung (vorsaetzlich versucht verstaendigt : Bool)
  deriving DecidableEq, Repr

/-- Die in lit a aufgezählten Bestimmungen: § 1 Abs 2, § 31 Abs 1, § 34 Abs 3 (nur diese Absätze), § 45 und die §§ 47 bis 56. -/
def erfassteBestimmung (p a : Nat) : Bool :=
  (p == 1 && a == 2) || (p == 31 && a == 1) || (p == 34 && a == 3) || p == 45 || (47 ≤ p && p ≤ 56)

/-- **§ 72 Abs 1**: Höchste Geldstrafe in Cent; `none`, wenn keine Übertretung nach § 72 vorliegt (nicht erfasste Bestimmung,
    gemeldete Fahrlässigkeit, eine strengere andere Verwaltungsstrafbestimmung) und für eine Tat vor dem Geltungsbeginn der Fassung.
    Der Versuch ist nur bei Vorsatz erfasst („jede vorsätzliche, wenn auch nur versuchte“).
    @key 20000303/p72/abs1 -/
def hoechststrafeCent (tatTag : Datum) (strengereStrafe : Bool) (tat : Tat) : Option Nat :=
  if tatTag.lt giltAb || strengereStrafe then none
  else match tat with
    | .zuwiderhandlung p a => if erfassteBestimmung p a then some 50000 else none
    | .behinderungGemeingebrauch => some 50000
    | .beschaedigung vorsaetzlich versucht verstaendigt =>
      if vorsaetzlich then some 50000
      else if versucht || verstaendigt then none else some 50000

/-- **§ 72 Abs 2**: Ersatzfreiheitsstrafen werden nicht verhängt.
    @key 20000303/p72/abs2 -/
def ersatzfreiheitsstrafeTage : Nat := 0

/-- **Es gibt keine Ersatzfreiheitsstrafe** (Entfaltung der Definition). -/
theorem keine_ersatzfreiheitsstrafe : ersatzfreiheitsstrafeTage = 0 := rfl

/-- **Ist die Tat nach einer anderen Bestimmung strenger bedroht, greift § 72 nicht.** -/
theorem ktnstrg_strengere_strafe_geht_vor (d : Datum) (t : Tat) : hoechststrafeCent d true t = none := by
  simp [hoechststrafeCent]

/-- **Fahrlässig verursacht und unverzüglich gemeldet ist keine Übertretung nach lit c**; vorsätzlich bleibt strafbar, gemeldet oder nicht. -/
theorem fahrlaessige_meldung_straflos (d : Datum) (s : Bool) (h : d.lt giltAb = false) (v : Bool) :
    hoechststrafeCent d false (.beschaedigung false v true) = none ∧
      hoechststrafeCent d false (.beschaedigung true v s) = some 50000 := by
  cases v <;> simp [hoechststrafeCent, h]

example : hoechststrafeCent ⟨2025, 1, 1⟩ false (.zuwiderhandlung 53 1) = some 50000 ∧
    hoechststrafeCent ⟨2025, 1, 1⟩ false (.zuwiderhandlung 46 1) = none ∧ hoechststrafeCent ⟨2025, 1, 1⟩ false (.zuwiderhandlung 57 1) = none ∧
    hoechststrafeCent ⟨2025, 1, 1⟩ false (.zuwiderhandlung 31 1) = some 50000 ∧ hoechststrafeCent ⟨2025, 1, 1⟩ false (.zuwiderhandlung 31 2) = none ∧
    hoechststrafeCent ⟨2025, 1, 1⟩ false .behinderungGemeingebrauch = some 50000 ∧
    hoechststrafeCent ⟨2025, 1, 1⟩ false (.beschaedigung false false false) = some 50000 ∧
    hoechststrafeCent ⟨2025, 1, 1⟩ false (.beschaedigung false true false) = none ∧
    hoechststrafeCent ⟨2017, 3, 9⟩ false .behinderungGemeingebrauch = none ∧
    hoechststrafeCent ⟨2017, 3, 10⟩ false .behinderungGemeingebrauch = some 50000 := by decide
example : hoechststrafeCent ⟨2025, 1, 1⟩ false (.beschaedigung false true true) = none :=
  (fahrlaessige_meldung_straflos ⟨2025, 1, 1⟩ false (by decide) true).1

end AustrianLawLean.KtnStrG.Strafen
