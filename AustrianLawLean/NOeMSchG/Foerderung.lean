import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Musikschulgesetz 2000: Förderung des Landes bis 31. Dezember 2026 (§§ 12 und 13 NÖ MSchG 2000)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Niederösterreich (Gesetzesnummer `20000771`). § 12 (`LNO40007251`) und § 13 (`LNO40007252`)
in der Fassung, die das RIS mit dem Erfassungsstichtag 1. Jänner 2015 bis zum 31. Dezember 2026 ausweist. Ab dem 1. Jänner 2027 gelten
§§ 12 und 13 in der Fassung LGBl. Nr. 16/2024 (§ 16 Abs 3, siehe `NOeMSchG/Foerderung2027.lean`). Quelle: Rechtsinformationssystem des
Bundes (RIS), abgerufen am 26. Dezember 2026, CC BY 4.0.

Zitate (Wortlaut der Fassung bis 31. Dezember 2026):
* **§ 12 Abs 2 Satz 1 NÖ MSchG 2000:** „Die sich aus § 13 ergebende Höhe der Förderung einer Musikschule verringert sich bis zu 25 %, wenn die von der Landesregierung festzusetzenden Maßnahmen bezüglich der strukturellen Vorgaben der Unterrichtsformen und Angebote, wie insbesondere der Anteil der Wochenstunden im Einzelunterricht, der Anteil der Ergänzungsfächer und der Anteil der Wochenstunden im Hauptfachunterricht in einem festzulegenden Fachbereich, nicht eingehalten werden.“
* **§ 13 Abs 1 Satz 3 NÖ MSchG 2000:** „Die Basisförderung setzt voraus, daß sich der Musikschulerhalter bereit erklärt, folgende Schüler aufzunehmen:“
* **§ 13 Abs 2 NÖ MSchG 2000:** „bis zu 100 Wochenstunden € 3.500,– pro Jahr, wobei dies bis zum 31. Dezember 2008 gilt und daher ab dem 1. Jänner 2009 diese Förderung entfällt;“ (die weiteren Staffeln bis „über 450 Wochenstunden € 17.500,– pro Jahr“).
* **§ 13 Abs 3 Z 1 NÖ MSchG 2000:** „Gefördert wird maximal jene Anzahl der Wochenstunden, die gemäß NÖ Musikschulplan für die betreffende Musikschule einschließlich ihrer Außenstellen vorgesehen ist.“
* **§ 13 Abs 3 Z 3 NÖ MSchG 2000:** „Wochenstunden, die von Lehrkräften abgehalten werden, die durch den Musikschulerhalter besser als nach ihrer Berufsqualifikation gemäß § 46d NÖ Gemeinde-Vertragsbedienstetengesetz 1976, LGBl. 2420, eingereiht sind, werden so gefördert, als ob sie entsprechend ihrer Berufsqualifikation gemäß § 46d NÖ Gemeinde-Vertragsbedienstetengesetz 1976, LGBl. 2420, eingereiht wären.“
* **§ 13 Abs 3 Z 4 NÖ MSchG 2000:** „Für die in einem oder mehreren Ergänzungsfächern gemäß § 4 Abs. 1 abgehaltenen Wochenstunden gebühren im Rahmen der Wochenstundenförderung pro Wochenstunde zusätzliche 25 Punkte, insofern der Musikschulerhalter kein Schulgeld für ein oder mehrere Ergänzungsfächer einhebt.“
* **§ 13 Abs 4 NÖ MSchG 2000:** „Von den für die niederösterreichischen Musikschulen gemäß § 13 zur Verfügung zu stellenden Gesamtmitteln ist ein Betrag von höchstens 5 % als Strukturförderung jeweils auf Vorschlag des Musikschulbeirates“ zu vergeben.

Punktetabelle des § 13 Abs 3 Z 2 (Lohnstufe 1 bis 19, Entlohnungsgruppen MS1 bis MS4): in Hundertstelpunkten als Daten
(`punkteHundertstel`).

Lesarten (der Wortlaut entscheidet sie nicht):
* **Annahme:** Die Musikschule entspricht dem Gesetz und steht im NÖ Musikschulplan (§ 12 Abs 1); diese Tatsache ist nicht Eingabe.
* **Staffelgrenzen:** „bis zu 150 Wochenstunden“ und die nächsten Zeilen sind Stufen, die jeweils oben einschließen; eine Musikschule
  mit genau 150 Wochenstunden steht in der Stufe „bis zu 150“. Die Wochenstunden werden in Zehntelstunden eingegeben.
* **Kürzung:** „verringert sich bis zu 25 %“ gibt einen Rahmen; die Höhe im Einzelfall legt die Regelung im Musikschulplan fest. Das
  Modell liefert die Grenzen, nicht den Betrag.
* **Punktewert:** Er ist der Quotient aus Budget und Gesamtpunkten; das Gesetz rundet nicht, das Modell rechnet in Brüchen (`Rat`).
* **Zuschlag der Ergänzungsfächer:** „insofern … kein Schulgeld für ein oder mehrere Ergänzungsfächer einhebt“: Das Modell gewährt den
  Zuschlag, wenn für die betreffenden Ergänzungsfachstunden kein Schulgeld eingehoben wird (Eingabe `ohneSchulgeld`).

Nicht modelliert: § 12 Abs 3 bis 7 (Nachweis, Verwendung, Verordnung), die Maßnahmen und ihr Ausmaß im Musikschulplan, die Rückerstattung
(Verordnung), § 15 Abs 1 bis 5a (Übergang, etwa die Förderung nach dem Stand 2005), die Entlohnungsstufen nach dem NÖ Gemeinde-Vertragsbedienstetengesetz 1976, die Verteilung der Strukturförderung.

## Geltungsbeginn

Die Abschnitte III und IV gelten seit dem 1. Jänner 2000 (§ 16 Abs 1); frühere Fassungen der §§ 12 und 13 sind im RIS nicht vor dem
Erfassungsstichtag 1. Jänner 2015 nachweisbar. Die Funktionen mit Kalenderjahr (das Förderjahr ist das Kalenderjahr, § 12 Abs 6)
antworten für die Förderjahre 2015 bis 2026, sonst `none`. Gelesen: §§ 15 und 16 (Übergang, Inkrafttreten).

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Justiz, Vwgh, Vfgh, Lvwg; Norm ‚NÖ Musikschulgesetz 2000‘): keine Treffer (Vermerk im Modul
`NOeMSchG/Schulgeld.lean`).

## Befunde

* **Unter 100 Wochenstunden gibt es seit 2009 keine Basisförderung (`basis_bis_100_entfaellt`).**
* **Die Basisförderung steigt nie mit weniger Wochenstunden (`basis_monoton`).**
* **In der Punktetabelle steigt jede Gruppe mit der Lohnstufe, und MS1 liegt über MS2 über MS3 über MS4 (`punkte_steigt_mit_stufe`,
  `punkte_faellt_mit_gruppe`).**
-/

-- Modultabelle: §§ 12 und 13 NÖ MSchG 2000 bis 2026 (Basis-, Wochenstunden-, Strukturförderung, Kürzung) | `basis_monoton`, `punkte_steigt_mit_stufe`

namespace AustrianLawLean.NOeMSchG.Foerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Förderjahre, für die die alte Fassung gerechnet wird (Förderjahr gleich Kalenderjahr, § 12 Abs 6; § 16 Abs 3). -/
def alteFassungGilt (jahr : Nat) : Bool := 2015 ≤ jahr && jahr ≤ 2026

/-- § 13 Abs 2: die Basisförderung in ganzen Cent nach den Wochenstunden in Zehntelstunden (1 000 Zehntel sind 100 Wochenstunden),
    geschrieben als Summe der Zuwächse: über 100 Wochenstunden 5 250 Euro, je weitere 50 Stunden 1 750 Euro dazu, über 450 Stunden
    17 500 Euro. Die Zeile „bis zu 100“ entfällt seit 1. Jänner 2009. Die Staffelwerte prüfen die Beispiele an jeder Grenze. -/
def basisStaffelCent (stundenZehntel : Nat) : Nat :=
  (if 1000 < stundenZehntel then 525000 else 0) + (if 1500 < stundenZehntel then 175000 else 0)
    + (if 2000 < stundenZehntel then 175000 else 0) + (if 2500 < stundenZehntel then 175000 else 0)
    + (if 3000 < stundenZehntel then 175000 else 0) + (if 3500 < stundenZehntel then 175000 else 0)
    + (if 4000 < stundenZehntel then 175000 else 0) + (if 4500 < stundenZehntel then 175000 else 0)

/-- § 13 Abs 1 und 2: Basisförderung eines Förderjahrs. Ohne die Erklärung der Aufnahmebereitschaft (Abs 1) gibt es keine. Außerhalb der
    Förderjahre 2015 bis 2026 `none` (andere oder nicht gelesene Fassung). -/
def basisfoerderungCent (jahr : Nat) (aufnahmebereit : Bool) (stundenZehntel : Nat) : Option Nat :=
  if alteFassungGilt jahr then some (if aufnahmebereit then basisStaffelCent stundenZehntel else 0) else none

/-- Bis 100 Wochenstunden gibt es seit 2009 keine Basisförderung. -/
theorem basis_bis_100_entfaellt (s : Nat) (h : s ≤ 1000) : basisStaffelCent s = 0 := by
  unfold basisStaffelCent
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega),
    ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]

/-- Mehr Wochenstunden bringen nie weniger Basisförderung. -/
theorem basis_monoton (a b : Nat) (h : a ≤ b) : basisStaffelCent a ≤ basisStaffelCent b := by
  have m : ∀ (g c : Nat), (if g < a then c else 0) ≤ (if g < b then c else 0) := by
    intro g c
    split
    · rw [ite_eq_left (by omega)]
      exact Nat.le_refl _
    · exact Nat.zero_le _
  unfold basisStaffelCent
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add
    (m _ _) (m _ _)) (m _ _)) (m _ _)) (m _ _)) (m _ _)) (m _ _)) (m _ _)

/-- Beispiele: 100,0 Wochenstunden 0 Euro, 100,1 Wochenstunden 5 250 Euro, 150,0 noch 5 250 Euro, 150,1 schon 7 000 Euro. -/
example : basisStaffelCent 1000 = 0 ∧ basisStaffelCent 1001 = 525000 ∧ basisStaffelCent 1500 = 525000
    ∧ basisStaffelCent 1501 = 700000 := by decide

/-- Beispiele der übrigen Stufengrenzen: 200, 250, 300, 350, 400, 450 Wochenstunden und darüber. -/
example : basisStaffelCent 2000 = 700000 ∧ basisStaffelCent 2001 = 875000 ∧ basisStaffelCent 2500 = 875000
    ∧ basisStaffelCent 2501 = 1050000 ∧ basisStaffelCent 3000 = 1050000 ∧ basisStaffelCent 3001 = 1225000
    ∧ basisStaffelCent 3500 = 1225000 ∧ basisStaffelCent 3501 = 1400000 ∧ basisStaffelCent 4000 = 1400000
    ∧ basisStaffelCent 4001 = 1575000 ∧ basisStaffelCent 4500 = 1575000 ∧ basisStaffelCent 4501 = 1750000 := by decide

/-- Beispiele zum Förderjahr: 2014 und 2027 nicht gerechnet; ohne Aufnahmebereitschaft keine Basisförderung. -/
example : basisfoerderungCent 2014 true 4000 = none ∧ basisfoerderungCent 2027 true 4000 = none
    ∧ basisfoerderungCent 2015 true 4000 = some 1400000 ∧ basisfoerderungCent 2026 false 4000 = some 0 := by decide

/-! ## Wochenstundenförderung nach Punkten (§ 13 Abs 3) -/

/-- Die vier Entlohnungsgruppen der Tabelle. -/
inductive Gruppe where
  | ms1 | ms2 | ms3 | ms4
  deriving DecidableEq, Repr

/-- § 13 Abs 3 Z 2: die Punktetabelle, Zeile je Lohnstufe 1 bis 19, in Hundertstelpunkten (MS1, MS2, MS3, MS4). -/
def punkteZeilen : List (Nat × Nat × Nat × Nat) :=
  [(7568, 6109, 3950, 1921), (7883, 6321, 4084, 1970), (8198, 6533, 4217, 2018), (8513, 6745, 4350, 2066),
   (8828, 6957, 4484, 2115), (9143, 7169, 4617, 2163), (9458, 7381, 4750, 2212), (9773, 7593, 4883, 2260),
   (10087, 7805, 5017, 2309), (10403, 8017, 5150, 2357), (10928, 8380, 5394, 2454), (11452, 8744, 5639, 2551),
   (11978, 9108, 5883, 2648), (12503, 9471, 6127, 2745), (13028, 9834, 6372, 2842), (13553, 10198, 6616, 2939),
   (14078, 10562, 6860, 3036), (14603, 10925, 7105, 3133), (15128, 11288, 7349, 3230)]

/-- Punkte je geförderte Wochenstunde in Hundertsteln; `none` außerhalb der Lohnstufen 1 bis 19. -/
def punkteHundertstel (g : Gruppe) (lohnstufe : Nat) : Option Nat :=
  if lohnstufe = 0 then none
  else punkteZeilen[lohnstufe - 1]?.map fun (a, b, c, d) =>
    match g with
    | .ms1 => a
    | .ms2 => b
    | .ms3 => c
    | .ms4 => d

/-- § 13 Abs 3 Z 3: Wer besser als nach der Berufsqualifikation eingereiht ist, wird nach der Qualifikation gefördert. Die Reihenfolge ist
    MS1 (höchste) bis MS4. -/
def Gruppe.rang : Gruppe → Nat
  | .ms1 => 1
  | .ms2 => 2
  | .ms3 => 3
  | .ms4 => 4

/-- Die Gruppe, nach der gefördert wird: Ist die Einreihung besser (kleinerer Rang) als die Qualifikation, zählt die Qualifikation. -/
def foerderGruppe (einreihung qualifikation : Gruppe) : Gruppe :=
  if einreihung.rang < qualifikation.rang then qualifikation else einreihung

/-- Die geförderte Gruppe ist nie besser als die Qualifikation. -/
theorem foerderGruppe_nie_ueber_qualifikation (e q : Gruppe) : q.rang ≤ (foerderGruppe e q).rang := by
  cases e <;> cases q <;> decide

/-- Eine schlechtere oder gleiche Einreihung bleibt die Fördergruppe. **Lesart:** § 13 Abs 3 Z 2 und 3 sagen nicht, was bei einer
schlechteren Einreihung gilt; das Modell nimmt die Einreihung. -/
theorem foerderGruppe_nicht_besser (e q : Gruppe) (h : q.rang ≤ e.rang) : foerderGruppe e q = e := by
  unfold foerderGruppe
  rw [ite_eq_right (by omega)]

example : foerderGruppe .ms1 .ms2 = .ms2 ∧ foerderGruppe .ms3 .ms2 = .ms3 := by decide

/-- § 13 Abs 3 Z 4: zusätzliche 25 Punkte (2 500 Hundertstel) je Wochenstunde in Ergänzungsfächern, wenn kein Schulgeld dafür eingehoben
    wird. -/
def zuschlagHundertstel (ergaenzungsfach ohneSchulgeld : Bool) : Nat :=
  if ergaenzungsfach && ohneSchulgeld then 2500 else 0

/-- Eine Stundengruppe: Lehrperson (Gruppe nach Einreihung und Qualifikation, Lohnstufe), Ergänzungsfach und Schulgeld, geförderte
    Wochenstunden in Zehntelstunden. -/
structure Stunden where
  einreihung : Gruppe
  qualifikation : Gruppe
  lohnstufe : Nat
  ergaenzungsfach : Bool
  ohneSchulgeld : Bool
  zehntel : Nat

/-- § 13 Abs 3 Z 2 bis 4: die Punkte einer Stundengruppe in Tausendsteln (Hundertstelpunkte mal Zehntelstunden). `none` außerhalb der
    Lohnstufen. -/
def punkte (s : Stunden) : Option Nat :=
  (punkteHundertstel (foerderGruppe s.einreihung s.qualifikation) s.lohnstufe).map fun p =>
    (p + zuschlagHundertstel s.ergaenzungsfach s.ohneSchulgeld) * s.zehntel

/-- § 13 Abs 3 Z 1: Gefördert wird höchstens die im Musikschulplan vorgesehene Zahl an Wochenstunden. -/
def foerderbareStundenZehntel (gehalten vorgesehen : Nat) : Nat := min gehalten vorgesehen

theorem foerderbar_hoechstens_plan (g v : Nat) : foerderbareStundenZehntel g v ≤ v := Nat.min_le_right _ _

example : foerderbareStundenZehntel 4200 4000 = 4000 ∧ foerderbareStundenZehntel 3900 4000 = 3900 := by decide

/-- § 13 Abs 3 letzter Satz der Z 2: der Wert eines Punktes aus den Budgetmitteln geteilt durch alle Punkte (Punkte in Tausendsteln);
    `none`, wenn es keine Punkte gibt. -/
def punktwert (budgetCent gesamtTausendstel : Nat) : Option Rat :=
  if gesamtTausendstel = 0 then none else some ((budgetCent : Rat) * 1000 / gesamtTausendstel)

/-- Wochenstundenförderung in Cent: Punkte mal Punktwert. -/
def stundenfoerderungCent (punkteTausendstel : Nat) (wert : Rat) : Rat := (punkteTausendstel : Rat) / 1000 * wert

/-- Beispiel: MS2, Lohnstufe 6, Ergänzungsfach ohne Schulgeld, 2 Wochenstunden: (71,69 + 25) · 2 = 193,38 Punkte. -/
example : punkte ⟨.ms2, .ms2, 6, true, true, 20⟩ = some 193380 := rfl

/-- Beispiel: dieselben Stunden mit Schulgeld: ohne Zuschlag. -/
example : punkte ⟨.ms2, .ms2, 6, true, false, 20⟩ = some 143380 := rfl

/-- Beispiel: über der Qualifikation eingereiht (MS1 statt MS2), gefördert als MS2. -/
example : punkte ⟨.ms1, .ms2, 6, false, false, 10⟩ = some 71690 := rfl

/-- Beispiel: Lohnstufe 0 und 20 stehen nicht in der Tabelle. -/
example : punkte ⟨.ms1, .ms1, 0, false, false, 10⟩ = none ∧ punkte ⟨.ms1, .ms1, 20, false, false, 10⟩ = none := by decide

/-- Beispiel: 1 000 Cent Budget, 2 Punkte insgesamt: Punktwert 500 Cent; die Förderung aller Punkte ist wieder das Budget. -/
example : punktwert 1000 2000 = some 500 ∧ stundenfoerderungCent 2000 500 = 1000 := by
  constructor
  · decide +kernel
  · decide +kernel

example : punktwert 1000 0 = none := rfl

/-- Die Punkte steigen in jeder Gruppe mit der Lohnstufe (Konsistenz der Tabelle). -/
theorem punkte_steigt_mit_stufe (g : Gruppe) : ∀ i < 18, ∀ a b : Nat,
    punkteHundertstel g (i + 1) = some a → punkteHundertstel g (i + 2) = some b → a < b := by
  have h : (List.range 18).all (fun i =>
      match punkteHundertstel g (i + 1), punkteHundertstel g (i + 2) with
      | some a, some b => decide (a < b)
      | _, _ => false) = true := by cases g <;> decide
  intro i hi a b ha hb
  have hi' := List.all_eq_true.mp h i (List.mem_range.mpr hi)
  simp [ha, hb] at hi'
  exact hi'

/-- In jeder Lohnstufe liegt MS1 über MS2, MS2 über MS3 und MS3 über MS4. -/
theorem punkte_faellt_mit_gruppe : ∀ z ∈ punkteZeilen, z.2.2.2 < z.2.2.1 ∧ z.2.2.1 < z.2.1 ∧ z.2.1 < z.1 := by
  decide

example : punkteHundertstel .ms1 19 = some 15128 ∧ punkteHundertstel .ms4 1 = some 1921 := by decide

/-! ## Kürzung (§ 12 Abs 2) und Strukturförderung (§ 13 Abs 4) -/

/-- § 12 Abs 2: Die Förderung nach § 13 verringert sich bis zu 25 %, wenn die Strukturvorgaben nicht eingehalten werden. Ergebnis: die
    kleinste und die größte mögliche gekürzte Förderung in Cent; eingehalten: ungekürzt. -/
def gekuerzteFoerderungRahmen (vorgabenEingehalten : Bool) (foerderungCent : Nat) : Rat × Rat :=
  if vorgabenEingehalten then ((foerderungCent : Rat), (foerderungCent : Rat))
  else ((foerderungCent : Rat) * 3 / 4, (foerderungCent : Rat))

example : gekuerzteFoerderungRahmen false 100000 = (75000, 100000) := by decide +kernel
example : gekuerzteFoerderungRahmen true 100000 = (100000, 100000) := by decide +kernel

/-- § 13 Abs 4: höchstens 5 % der Gesamtmittel als Strukturförderung. -/
def strukturZulaessig (strukturCent gesamtCent : Nat) : Bool := strukturCent * 20 ≤ gesamtCent

theorem struktur_genau_bis_2026 (s g : Nat) : strukturZulaessig s g = true ↔ s * 100 ≤ g * 5 := by
  unfold strukturZulaessig
  simp only [decide_eq_true_eq]
  omega

example : strukturZulaessig 500 10000 = true ∧ strukturZulaessig 501 10000 = false := by decide

end AustrianLawLean.NOeMSchG.Foerderung
