import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorausvermächtnis am Hausrat und Geltungsbeginn des Erbrechts (§§ 745, 1503 Abs 7 ABGB)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ABGB (Gesetzesnummer `10001622`): § 745 (`NOR40173041`), § 1503 (`NOR40279769`). `ABGB.Erbrecht` rechnet das Wohnrecht
(`pruefeVorausvermaechtnisWohnrecht`); hier stehen der zweite Teil des § 745 Abs 1, die Haushaltssachen, und der Stichtag der Reform.

Zitate:
* **§ 745 Abs 1:** „Sofern der Ehegatte oder eingetragene Partner nicht rechtmäßig enterbt worden ist, gebühren ihm als gesetzliches Vorausvermächtnis das Recht, in der Ehe- oder Partnerschaftswohnung weiter zu wohnen, und die zum ehelichen oder partnerschaftlichen Haushalt gehörenden beweglichen Sachen, soweit sie zu dessen Fortführung entsprechend den bisherigen Lebensverhältnissen erforderlich sind.“
* **§ 745 Abs 2:** „Dem Lebensgefährten des Verstorbenen steht ein solches gesetzliches Vermächtnis zu, sofern er mit dem Verstorbenen als dessen Lebensgefährte zumindest in den letzten drei Jahren im gemeinsamen Haushalt gelebt hat und der Verstorbene im Zeitpunkt des Todes weder verheiratet war noch in einer eingetragenen Partnerschaft gelebt hat. Die in Abs. 1 erwähnten Rechte enden ein Jahr nach dem Tod des Verstorbenen.“
* **§ 1503 Abs 7 Z 2:** „Soweit im Folgenden nichts anderes bestimmt ist, sind die nach Z 1 mit 1. Jänner 2017 in Kraft tretenden Bestimmungen anzuwenden, wenn der Verstorbene nach dem 31. Dezember 2016 verstorben ist.“

## Rechtsprechung

* **OGH RS0135541** (2Ob38/25i, 29. 7. 2025): »Kunstwerke, die nicht ohnehin als Werke der angewandten Kunst im Haushalt eine Gebrauchsfunktion erfüllten, können unter das Vorausvermächtnis nach § 745 Abs 1 ABGB fallen, wenn sie durch Aufhängen oder Aufstellen zur Dekoration der Ehewohnung dienten.« (nur Rechtssatz gelesen)

## Befunde

* **Auch Haushaltssachen (`hausrat_ehegatte`):** Der nicht rechtmäßig enterbte Ehegatte bekommt neben dem Wohnrecht die Haushaltssachen, soweit sie erforderlich sind.
* **Lebensgefährte (`hausrat_lebensgefaehrte`):** Drei Jahre gemeinsamer Haushalt und ein unverheirateter Verstorbener; das Recht endet nach einem Jahr (§ 745 Abs 2 Satz 2).

## Annahmen

(1) Ob eine Sache zur Fortführung des Haushalts erforderlich ist, ist eine Wertung. (2) Die Wiederverehelichung beendet nach RS0134927 das Wohnrecht; ob sie auch die schon übergebenen Sachen betrifft, sagt der Rechtssatz nicht, das Modell lässt sie dafür unberücksichtigt.

## Nicht modelliert

* @nicht-modelliert 10001622/p745/abs2/satz2: Befristung der Lebensgefährtenrechte auf ein Jahr (keine Datumsrechnung hier; `ABGB.Erbrecht` führt sie als Ergebnis).
* @nicht-modelliert 10001622/p1503: die übrigen Übergangs- und Inkrafttretensregeln; hier zählt nur Abs 7 Z 2 als Stichtag (`neuesErbrecht`).
* Die Befristung der Lebensgefährtenrechte auf ein Jahr als Datumsrechnung.
* Die Aufteilung zwischen mehreren Personen und das Verhältnis zum Mietvertrag (§ 14 MRG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 745 ABGB (Haushaltssachen), § 1503 Abs 7 Z 2 | `hausrat_ehegatte`, `hausrat_lebensgefaehrte`, `neuesErbrecht_grenze`

set_option autoImplicit false

namespace AustrianLawLean.ABGB.VorausvermaechtnisHausrat

open AustrianLawLean.ABGB.Erbrecht
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- **§ 745 Abs 1 und 2 (mit § 746):** Gebühren der fragenden Person die zum Haushalt gehörenden Sachen? `erforderlich`: Sind sie zur Fortführung des Haushalts entsprechend den bisherigen
    Lebensverhältnissen nötig? Ehegatten brauchen ein gesetzliches Erbrecht ohne Auflösungsfall und keine rechtmäßige Enterbung; Lebensgefährten drei Jahre gemeinsamen Haushalt, der Verstorbene
    darf weder verheiratet noch in eingetragener Partnerschaft gewesen sein.
    * @key 10001622/p745/abs1, 10001622/p745/abs2/satz1 -/
def hausrat745 (ehegatte : Option EhegattenStatus) (lebensgefaehrte : Option LebensgefaehrtenStatus) (erforderlich : Wertung) : Wertung :=
  let lg : Wertung := match lebensgefaehrte with
    | some l => if l.dreiJahreGemeinsamerHaushalt then erforderlich else .nein
    | none => .nein
  match ehegatte with
  | some e =>
    if e.hatGesetzlichesErbrecht && !e.rechtmaessigEnterbt then erforderlich
    else if e.aufrecht then .nein
    else lg
  | none => lg

/-- **§ 1503 Abs 7 Z 2:** Gilt das Erbrecht in der Fassung des ErbRÄG 2015? Ja, wenn die Person nach dem 31. Dezember 2016 gestorben ist.
    * @key 10001622/p1503/abs7/z2 -/
def neuesErbrecht (tod : Datum) : Bool := Datum.lt ⟨2016, 12, 31⟩ tod

/-- **Satz (§ 745 Abs 1):** Der nicht rechtmäßig enterbte Ehegatte bekommt die Sachen genau dann, wenn sie erforderlich sind, auch nach Wiederverehelichung. -/
theorem hausrat_ehegatte (lg : Option LebensgefaehrtenStatus) (w : Wertung) (neu : Bool) :
    hausrat745 (some ⟨true, false, false, neu⟩) lg w = w ∧ hausrat745 (some ⟨true, false, true, neu⟩) lg w = .nein ∧
    hausrat745 (some ⟨true, true, false, neu⟩) lg w = .nein := by
  cases neu <;> simp [hausrat745, EhegattenStatus.hatGesetzlichesErbrecht]

/-- **Satz (§ 745 Abs 2):** Der Lebensgefährte braucht drei Jahre gemeinsamen Haushalt; neben einem aufrechten Ehegatten hat er nichts. -/
theorem hausrat_lebensgefaehrte (b : Bool) (w : Wertung) :
    hausrat745 none (some ⟨true, b⟩) w = w ∧ hausrat745 none (some ⟨false, b⟩) w = .nein ∧
    hausrat745 (some ⟨true, true, false, false⟩) (some ⟨true, b⟩) w = .nein ∧ hausrat745 (some ⟨false, false, false, false⟩) (some ⟨true, b⟩) w = w ∧
    hausrat745 none none w = .nein := by
  cases b <;> simp [hausrat745, EhegattenStatus.hatGesetzlichesErbrecht]

/-- **Satz (§ 1503 Abs 7 Z 2, Grenztage):** Tod am 31. Dezember 2016 altes, am 1. Jänner 2017 neues Recht. -/
theorem neuesErbrecht_grenze : neuesErbrecht ⟨2016, 12, 31⟩ = false ∧ neuesErbrecht ⟨2017, 1, 1⟩ = true := by
  decide

end AustrianLawLean.ABGB.VorausvermaechtnisHausrat
