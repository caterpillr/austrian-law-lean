import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ElAbgG.Abgabe
import AustrianLawLean.Grundlagen.Datum

/-! # Elektrizitätsabgabe und Bahnstrom

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, ElAbgG § 4 (NOR40246253).

§ 4 Abs 3 Satz 1 (Auszug): „Die Abgabe auf Bahnstrom aus anderen als erneuerbaren Energieträgern und auf Bahnstrom, der nicht von Eisenbahnunternehmen selbst erzeugt wurde, beträgt 0,0018 Euro je kWh.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* ElAbgG § 5 (NOR40258734)
* ElAbgG § 7 (NOR40273847)
* BAO § 204 (NOR40246305)
* BAO § 108 (NOR12043881)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10005027/p4/abs1/satz1: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs1/z1: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs1/z2: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs2: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs3/satz2: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs3/satz3: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs3/satz4: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs3/satz5: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs3/z1: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs3/z2: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs3/s1/satz1: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.
@nicht-modelliert 10005027/p4/abs3/s1/satz2: Nur der Satz des vorab qualifizierten Bahnstroms. Bemessungsgrundlage und Anspruchsprüfung sind eigenständig.

## Befunde

* **Modellabweichung** (`bahn`) — ElAbgG § 4 Abs. 3. Die bisherigen Werte 18, 64 und 132 werden im Grundmodul auf 180, 640 und 1.320 Millicent berichtigt. Ein Euro entspricht 100.000 Millicent.
* **Modellgrenze** (`abrechnung`) — Nur für 2026. Die Monatsdaten enthalten kein Jahr. Der Aufrufer muss fremde Perioden ausschließen.
* **Modellgrenze** (`bahnAntragsende`) — ElAbgG § 5 Abs. 8. Nur Bahnstrom. Die Sperre von Mai 2022 bis Ende 2024 darf nicht auf Vergütungen nach § 2 übertragen werden.

## Nicht modelliert

* Gutschriften, jahresübergreifende Eingaben und andere Vergütungsarten nach § 2 ElAbgG.
-/
-- Modultabelle: Elektrizitätsabgabe und Bahnstrom | `millicent`, `cent`, `abrechnung`

/-- BAO §§ 108 und 210. Die Anwendbarkeit der Verschiebung ist vorab zu prüfen.
    Dieselben freien Tage wie bei § 33 Abs. 2 AVG, dynamischer ARG-Kalender. -/
private def fristAT (d : AustrianLawLean.Grundlagen.Datum) :=
  if d.gueltig && d.jahr ≥ 2000 then some (AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 d)
  else none

namespace AustrianLawLean.Stromabrechnung
open AustrianLawLean AustrianLawLean.ElAbgG.Abgabe AustrianLawLean.Grundlagen

/- ElAbgG 10005027 §§ 4, 5 Abs. 2,4,6–8, 7 Abs. 11–12,16–17.
   Kalenderjahr 2026. Monatswerte vor Rundung, ohne negative Korrekturen.
   Die Jahresmenge je Satz wird vor der Rundung zusammengefasst. -/
inductive Modus where | nichtErhoben | jaehrlich | monatlich | gemischt
  deriving DecidableEq, Repr
structure Monat where
  normalKwh : Nat
  skzgKwh : Nat
  bahnKwh : Nat
  deriving Repr

def millicent (m : Monat) := m.normalKwh*820 + m.skzgKwh*100 + m.bahnKwh*180
def cent (x : Nat) := (x+500)/1000

/-- Nur der zulässige, trotz zumutbarer Schritte nicht ersetzte Betrag
    aus der Haftung des Netzbetreibers. Gutschriften gesondert klären.

    Modellgrenze — Nur für 2026. Die Monatsdaten enthalten kein Jahr. Der Aufrufer muss fremde
    Perioden ausschließen. -/
def abrechnung (jahr : Nat) (ms : List Monat) (netzbetreiber : Bool) (abzugCent : Nat) : Option (Modus × Nat) :=
  let brutto := cent (ms.map millicent).sum
  if jahr ≠ 2026 ∨ ms.length ≠ 12 ∨ (abzugCent > 0 ∧ !netzbetreiber) ∨ abzugCent > brutto then none else
    let betrag := jahresabgabeErhoben (brutto-abzugCent)
    let klein := fun m => nurJaehrlichZuEntrichten (cent (millicent m))
    let modus := if betrag = 0 then Modus.nichtErhoben
      else if ms.all klein then .jaehrlich
      else if ms.any klein then .gemischt else .monatlich
    some (modus,betrag)

/-- Nicht selbst erzeugter, nachweislich voll versteuerter Bahnstrom für
    Antrieb/Betrieb. Ab Mai 2022. Ergebnis in Millicent je kWh.

    Modellabweichung — ElAbgG § 4 Abs. 3. Die bisherigen Werte 18, 64 und 132 werden im Grundmodul auf 180, 640 und 1.320 Millicent berichtigt. Ein Euro entspricht 100.000 Millicent.
    @key 10005027/p4/abs3/satz1 -/
def bahn (jahr monat : Nat) : Option (Nat × Nat) :=
  if monat = 0 ∨ monat > 12 then none else do
    let s ← bahnstromSatz ⟨jahr,monat⟩
    let v ← bahnstromVerguetung ⟨jahr,monat⟩
    return (s,v)

theorem bahnstromEinheit : 180 + 640 = 820 ∧ 180 + 1320 = 1500 := by decide

def bahnAntragsende (jahr monat : Nat) (voll : Bool) : Option Datum := do
  let (_,satzM) ← bahn jahr monat
  if !voll || satzM == 0 then none else some ⟨jahr+1,12,31⟩

/-- Ein voller Monat mit Anspruch erfordert einen positiven Vergütungsbetrag.
    Weder eine Nullvergütung noch ein nicht erfasster Monat erzeugt einen Termin. -/
theorem bahnTerminBrauchtVerguetung (j m : Nat) (d : Datum)
    (h : bahnAntragsende j m true = some d) :
    ∃ a v, bahn j m = some (a,v) ∧ 0 < v := by
  cases hb : bahn j m with
  | none => simp [bahnAntragsende, hb] at h
  | some p =>
    obtain ⟨a,v⟩ := p
    refine ⟨a,v,rfl,?_⟩
    apply Nat.pos_of_ne_zero
    intro hv
    have hz : v = 0 := hv
    simp [bahnAntragsende, hb, hz] at h

/-- Modellgrenze — ElAbgG § 5 Abs. 8. Nur Bahnstrom. Die Sperre von Mai 2022 bis Ende 2024 darf
    nicht auf Vergütungen nach § 2 übertragen werden. -/
def bahnAntragsendeEffektiv (jahr monat : Nat) (voll : Bool) :=
  (bahnAntragsende jahr monat voll).bind (fristAT)

private def probe (m : Nat) : Monat := ⟨m,0,0⟩
example : abrechnung 2026 (List.replicate 12 (probe 508)) false 0 = some (.nichtErhoben,0) ∧
  abrechnung 2026 (probe 504 :: List.replicate 11 (probe 509)) false 0 = some (.jaehrlich,5004) ∧
  abrechnung 2026 (probe 504 :: List.replicate 11 (probe 509)) true 4 = some (.nichtErhoben,0) ∧
  bahnAntragsende 2024 12 true = none ∧ bahn 2026 1 = some (180,640) ∧
  bahn 2025 1 = some (180,1320) := by decide
end AustrianLawLean.Stromabrechnung
