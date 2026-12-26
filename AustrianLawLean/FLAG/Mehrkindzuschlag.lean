import AustrianLawLean.Grundlagen.Datum

/-!
# Mehrkindzuschlag (§§ 9 bis 9c FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 9 (`NOR40272263`, ab 1. Jänner 2026), § 9a (`NOR40092590`, ab
1. Jänner 2008), § 9b (`NOR12114293`, ab 1. Jänner 1999), § 9c (`NOR40093953`, ab 1. Juni 2008); Gesetzesnummer 10008220.

Zitate:
* **§ 9:** „Der Mehrkindzuschlag steht für jedes ständig im Bundesgebiet lebende dritte und weitere Kind zu, für das
  Familienbeihilfe gewährt wird. Ab 1. Jänner 2026 beträgt der Mehrkindzuschlag 24,4 € monatlich für das dritte und jedes weitere
  Kind.“
* **§ 9a Abs 1:** „Der Anspruch auf Mehrkindzuschlag ist abhängig vom Anspruch auf Familienbeihilfe und vom Einkommen des
  Kalenderjahres, das vor dem Kalenderjahr liegt, für das der Antrag auf Gewährung des Mehrkindzuschlages gestellt wird. Der
  Mehrkindzuschlag steht nur zu, wenn das zu versteuernde Einkommen (§ 33 Abs. 1 EStG 1988) des anspruchsberechtigten
  Elternteils und seines im gemeinsamen Haushalt lebenden Ehegatten oder Lebensgefährten 55 000 € nicht übersteigt. Das
  Einkommen des Ehegatten oder Lebensgefährten ist nur dann zu berücksichtigen, wenn dieser im Kalenderjahr, das vor dem
  Kalenderjahr liegt, für das der Mehrkindzuschlag beantragt wird, mehr als sechs Monate im gemeinsamen Haushalt gelebt hat.“
* **§ 9a Abs 2:** „Ein Verlustausgleich zwischen den Einkünften der im gemeinsamen Haushalt lebenden Ehegatten oder
  Lebensgefährten ist nicht zulässig.“
* **§ 9b:** „Der Mehrkindzuschlag ist für jedes Kalenderjahr gesondert bei dem für die Erhebung der Abgaben vom Einkommen
  zuständigen Finanzamt zu beantragen; er wird höchstens für fünf Jahre rückwirkend vom Beginn des Monats der Antragstellung
  gewährt.“

* **§ 53 Abs 1 Satz 2 (`NOR40246368`):** „Hiebei ist der ständige Aufenthalt eines Kindes in einem Staat des Europäischen
  Wirtschaftsraums nach Maßgabe der gemeinschaftsrechtlichen Bestimmungen dem ständigen Aufenthalt eines Kindes in Österreich
  gleichzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Der Betrag gilt ab 1. Jänner 2026 (§ 55 Abs 69 Z 2). Die Einkommensgrenze von 55 000 € gilt erstmals für das Kalenderjahr 2007
(§ 55 Abs 6). Für Monate vor 2026 und ab 2028 geben die Funktionen `none`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamLAG 1967 §9a" --gericht Vwgh` (0 Treffer in den Rechtssätzen).

## Lesarten

* **Zählung der Kinder:** § 9 nennt „jedes ständig im Bundesgebiet lebende dritte und weitere Kind“. Ob ein im Ausland
  lebendes Kind (außerhalb des EWR, § 53 Abs 1), für das Beihilfe gewährt wird, bei der Reihenfolge mitzählt, sagt der Wortlaut nicht. `anzahlZuschlaege` gibt
  die Zahl nur, wenn beide Zählweisen dasselbe ergeben, sonst `none`.
* **‚Verlustausgleich nicht zulässig‘:** Negatives Einkommen eines Partners zählt als 0 (`einkommenSummeCent`).

## Befunde

* **Fallbeil bei 55 000 € (`grenze_fallbeil`):** Ein Euro mehr Einkommen über der Grenze nimmt den ganzen Zuschlag, für drei
  Kinder also 292,80 € im Jahr.
* **Partner erst bei mehr als sechs Monaten (`partner_bis_sechs_monate_bleibt_aussen`):** Hat der Partner im Vorjahr höchstens sechs
  Monate im Haushalt gelebt, zählt sein Einkommen nicht, so hoch es ist.
* **Weniger als drei Kinder nie (`unter_drei_nie`).**

## Nicht modelliert

* @nicht-modelliert 10008220/p9/t1/satz1: Einleitung: verweist auf die Voraussetzungen der §§ 9a bis 9c.
* @nicht-modelliert 10008220/p9a/abs1/satz1: Abhängigkeit vom Anspruch auf Familienbeihilfe und vom Einkommen; umgesetzt in
  `Kind.familienbeihilfe` und `einkommenErlaubt`.
* @nicht-modelliert 10008220/p9b/t1/satz2: Auszahlung im Weg der Veranlagung.
* @nicht-modelliert 10008220/p9b/t1/satz3: Auszahlung ohne Veranlagung (§ 40 EStG 1988).
* @nicht-modelliert 10008220/p9b/t1/satz4: Verzicht zugunsten des anderen Elternteils.
* @nicht-modelliert 10008220/p9c/t1: Sinngemäße Anwendung der Bestimmungen über die Familienbeihilfe: Verweisung, nicht modelliert.
* Der Verzicht nach § 9b letzter Satz, die Auszahlung im Weg der Veranlagung und § 40 EStG 1988, die sinngemäße Anwendung der
  Bestimmungen über die Familienbeihilfe (§ 9c; Rückforderung: `FLAG/Rueckforderung.lean`).
* Die Beträge früherer Jahre und nach 2027 (eine Anpassung kann den Betrag ändern): `betragCent` gibt außerhalb 2026 und 2027
  `none`.
* Der Antrag für ein Jahr, das vor der Einkommensgrenze 55 000 € lag (erstmals für 2007, § 55 Abs 6).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 9, 9a, 9b FLAG 1967: Mehrkindzuschlag | `grenze_fallbeil`, `partner_bis_sechs_monate_bleibt_aussen`

namespace AustrianLawLean.FLAG.Mehrkindzuschlag

open AustrianLawLean.Grundlagen

/-- Ein Kind, für das Familienbeihilfe gewährt wird oder nicht, und ob es ständig im Bundesgebiet lebt; der ständige Aufenthalt
    in einem EWR-Staat steht dem nach § 53 Abs 1 Satz 2 gleich. -/
structure Kind where
  familienbeihilfe : Bool
  staendigImInlandOderEwr : Bool

/-- Die Zahl der Kinder, für die der Zuschlag zusteht („dritte und weitere“). `none`, wenn die beiden Zählweisen
    (Auslandskinder zählen mit oder nicht) auseinandergehen.

    @key 10008220/p9/t1/satz2 -/
def anzahlZuschlaege (kinder : List Kind) : Option Nat :=
  let inland := (kinder.filter fun k => k.familienbeihilfe && k.staendigImInlandOderEwr).length
  let alle := (kinder.filter fun k => k.familienbeihilfe).length
  let ohne := inland - 2
  let mit_ := min inland (alle - 2)
  if ohne = mit_ then some ohne else none

/-- § 9a Abs 1 und 2: Das maßgebliche Einkommen des Vorjahres in Cent. Verluste zählen nicht (Abs 2); das Einkommen des Partners
    zählt nur, wenn er im Vorjahr mehr als sechs Monate im Haushalt gelebt hat (`mehrAlsSechsMonate`).

    @key 10008220/p9a/abs1/satz3
    @key 10008220/p9a/abs2 -/
def einkommenSummeCent (eigenes : Int) (partner : Option (Int × Bool)) : Nat :=
  eigenes.toNat + match partner with
    | some (e, mehrAlsSechsMonate) => if mehrAlsSechsMonate then e.toNat else 0
    | none => 0

/-- § 9a Abs 1 Satz 2: die Einkommensgrenze in Cent. -/
def einkommensgrenzeCent : Nat := 5500000

/-- § 9a Abs 1 Satz 2: Die Grenze von 55 000 € („nicht übersteigt“).

    @key 10008220/p9a/abs1/satz2 -/
def einkommenErlaubt (summeCent : Nat) : Bool := decide (summeCent ≤ einkommensgrenzeCent)

/-- § 9 Satz 3: Der Monatsbetrag je berechtigtem Kind für einen Monat (Stichtag) von 2026 oder 2027.

    @key 10008220/p9/t1/satz3 -/
def betragCent (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ || Datum.le ⟨2028, 1, 1⟩ stichtag then none else some 2440

/-- Der Zuschlag je Monat in Cent. -/
def monatsbetragCent (stichtag : Datum) (summeCent : Nat) (kinder : List Kind) : Option Nat :=
  match betragCent stichtag, anzahlZuschlaege kinder with
  | some b, some n => some (if einkommenErlaubt summeCent then n * b else 0)
  | _, _ => none

/-- § 9b Satz 1: Rückwirkend höchstens fünf Jahre vom Beginn des Monats der Antragstellung. `monat` ist der Monatserste des
    begehrten Monats.

    @key 10008220/p9b/t1/satz1 -/
def monatGewaehrbar (antrag monat : Datum) : Bool :=
  Datum.le ⟨antrag.jahr, antrag.monat, 1⟩ (Datum.plusJahre monat 5)

/-- Ein Kind, für das Beihilfe gewährt wird und das im Inland lebt. -/
def inlandsKind : Kind := ⟨true, true⟩

/-- An der Grenze: 55 000 € geben den Zuschlag, ein Cent mehr nichts. -/
theorem grenze_fallbeil :
    monatsbetragCent ⟨2026, 1, 1⟩ 5500000 [inlandsKind, inlandsKind, inlandsKind] = some 2440 ∧
    monatsbetragCent ⟨2026, 1, 1⟩ 5500001 [inlandsKind, inlandsKind, inlandsKind] = some 0 := by decide

/-- Bis sechs Monate im Haushalt zählt das Einkommen des Partners nicht. -/
theorem partner_bis_sechs_monate_bleibt_aussen (e p : Int) :
    einkommenSummeCent e (some (p, false)) = e.toNat := by
  simp [einkommenSummeCent]

/-- Bei höchstens zwei Kindern mit Beihilfe gibt es keinen Zuschlag. -/
theorem unter_drei_nie (kinder : List Kind) (h : (kinder.filter fun k => k.familienbeihilfe).length ≤ 2) :
    anzahlZuschlaege kinder = some 0 := by
  have h2 : (kinder.filter fun k => k.familienbeihilfe && k.staendigImInlandOderEwr).length ≤
      (kinder.filter fun k => k.familienbeihilfe).length := by
    induction kinder with
    | nil => simp
    | cons k ks ih =>
      have ih' := ih (by
        rcases k with ⟨a, b⟩
        cases a <;> simp [List.filter] at h ⊢ <;> omega)
      rcases k with ⟨a, b⟩
      cases a <;> cases b <;> simp [List.filter] <;> omega
  have e1 : (kinder.filter fun k => k.familienbeihilfe && k.staendigImInlandOderEwr).length - 2 = 0 := by omega
  have e2 : (kinder.filter fun k => k.familienbeihilfe).length - 2 = 0 := by omega
  simp [anzahlZuschlaege, e1, e2]

example : einkommenSummeCent 3000000 (some (2500000, false)) = 3000000 :=
  partner_bis_sechs_monate_bleibt_aussen _ _
example : einkommenSummeCent 3000000 (some (2500000, true)) = 5500000 := by decide
example : einkommenSummeCent 6000000 (some (-1000000, true)) = 6000000 := by decide
example : einkommenSummeCent (-1000000) (some (6000000, true)) = 6000000 := by decide
example : einkommenSummeCent 5000000 none = 5000000 := by decide
example : anzahlZuschlaege [inlandsKind, inlandsKind] = some 0 := unter_drei_nie _ (by decide)
example : anzahlZuschlaege [inlandsKind, inlandsKind, inlandsKind, inlandsKind] = some 2 := by decide
example : anzahlZuschlaege [⟨true, false⟩, inlandsKind, inlandsKind] = none := by decide
example : anzahlZuschlaege [⟨true, false⟩, inlandsKind] = some 0 := by decide
example : anzahlZuschlaege [⟨false, true⟩, inlandsKind, inlandsKind] = some 0 := by decide
example : betragCent ⟨2025, 12, 31⟩ = none ∧ betragCent ⟨2028, 1, 1⟩ = none ∧ betragCent ⟨2027, 12, 31⟩ = some 2440 ∧
    betragCent ⟨2026, 1, 1⟩ = some 2440 := by decide
example : monatsbetragCent ⟨2028, 1, 1⟩ 0 [inlandsKind] = none := by decide
/-- Antrag am 15. März 2027: zurück bis März 2022, nicht Februar 2022. -/
example : monatGewaehrbar ⟨2027, 3, 15⟩ ⟨2022, 3, 1⟩ = true ∧ monatGewaehrbar ⟨2027, 3, 15⟩ ⟨2022, 2, 1⟩ = false := by
  decide

end AustrianLawLean.FLAG.Mehrkindzuschlag
