import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Steiermärkisches Landesverwaltungsgerichtsgesetz: Ruhestand der Landesverwaltungsrichter mit 65 (§ 34 Abs 2 Z 6)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000339, geltende Fassung am 30. Dezember 2026. § 34 steht in LST40036207, seit
13. Juni 2026. Die Fassung davor (LST40016243, 1. Jänner 2014 bis 12. Juni 2026) ist nicht gelesen. Das Modell
gibt deshalb für alle Monatsenden vor dem 13. Juni 2026 `none`: ob die frühere Fassung dieselbe Altersgrenze hatte,
ist offen. Die RIS-Anmerkung zu § 34 Abs 2 nennt die Änderungsgesetze LGBl. Nr. 175/2013 und LGBl. Nr. 53/2026; welche
Änderung Z 6 betrifft, ist nicht geprüft. Der Stichtag ist deshalb vorsichtig gewählt.

## Quellen

§ 34 Abs 2 Z 6 erster Satz: „Landesverwaltungsrichterinnen/Landesverwaltungsrichter treten mit Ablauf des Monats, in dem sie das 65. Lebensjahr vollendet haben, in den Ruhestand.“
§ 34 Abs 2 Z 6 dritter Satz: „Eine amtswegige Versetzung in den Ruhestand gemäß § 143 Stmk. L-DBR ist ausgeschlossen.“
§ 7 Abs 1 Z 3: das Amt endet „mit der Versetzung oder dem Übertritt in den Ruhestand“.

## Lesarten

* **Vollendung des 65. Lebensjahres (Lesart).** Die Regel knüpft an den Monat an, in dem das 65. Lebensjahr vollendet
  wird. Dafür gibt es zwei Lesarten (`Grundlagen/Vollendung`): am Geburtstag (VwGH 84/03/0354) oder mit Ablauf des Tages vor
  dem Geburtstag (VwGH 95/08/0240). Nur wenn beide den gleichen Monat nennen, gibt das Modell ein Datum; das ist bei
  Geburten am 1. eines Monats nicht der Fall.
* **Ende am Monatsende.** Das Amt endet mit Ablauf des Monats, also mit dem letzten Tag dieses Monats.
* **Keine Dienstunfähigkeitsversetzung ohne Enthebung.** Nach § 34 Abs 2 Z 6 zweiter Satz darf die Versetzung wegen
  Dienstunfähigkeit (§ 141 Abs 2 Z 1 Stmk. L-DBR) nur nach Enthebung nach § 7 Abs 2 Z 4 erfolgen. Das ist ein Verfahren; das
  Modell rechnet es nicht.

## Befunde

* **Geburt am 1. eines Monats.** Wer am 1. Juni 1961 geboren ist, vollendet das 65. Lebensjahr am 1. Juni 2026 (Lesart am
  Geburtstag: Amt bis 30. Juni 2026) oder am 31. Mai 2026 (Lesart Vortag: Amt bis 31. Mai 2026). Das Modell gibt für
  diesen Fall kein Datum.
* **Keine amtswegige Versetzung.** Wer die Altersgrenze erreicht, geht nach dem Gesetz von selbst; eine amtswegige
  Versetzung in den Ruhestand gemäß § 143 Stmk. L-DBR ist nach dem dritten Satz ausgeschlossen. Das Modell hat dafür keine Eingabe.

## Modell

`ruhestandMonatsende` gibt das Monatsende der Vollendung an (oder `none`, wenn die beiden Lesarten nicht übereinstimmen),
`ruhestandStmk` wendet die Fassung ab 13. Juni 2026 an. Beispiele und Sätze unten.

## Nicht modelliert

* Die Dienstunfähigkeitsversetzung (§ 34 Abs 2 Z 6 zweiter Satz, § 141 Stmk. L-DBR): Verfahren.
* § 7 Abs 1 Z 1, 2 und 4, Abs 2 und 3 (Tod, Auflösung des Dienstverhältnisses, Enthebung, einstweilige Enthebung): keine Altersregel.
* Die Besoldung (§ 35, Gehaltsklasse 17) und das Dienstrecht nach dem Stmk. L-DBR, auf das § 34 Abs 1 verweist.
* Die Fassung vor dem 13. Juni 2026: ungelesen.

## Rechtsprechung

Noch nicht abgefragt.

## Stand der Suche

Keine Entscheidung zur Altersgrenze gelesen.
-/
-- Modultabelle: § 34 Abs 2 Z 6, § 7 Abs 1 Z 3 Stmk LVwGG | `ruhestandStmk`, `stmk_ende_monatsletzter`

namespace AustrianLawLean.StmkLVwG.Ruhestand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassung, die das Modell kennt: ab 13. Juni 2026 (LST40036207). -/
def fassungBeginn : Datum := ⟨2026, 6, 13⟩

/-- § 34 Abs 2 Z 6: Ende des Monats, in dem das 65. Lebensjahr vollendet wird. Beide Lesarten (`Vollendung.Lesart`)
müssen denselben Monat ergeben, sonst `none`. -/
def ruhestandMonatsende (geb : Datum) : Option Datum :=
  Vollendung.eindeutig (fun l => Kuendigungstermin.monatsende (Vollendung.tag l geb 65))

/-- Die Regel nach der Fassung ab 13. Juni 2026. Ein Ende vor diesem Tag gilt nach einer Fassung, die das Modell nicht
gelesen hat: `none`. -/
def ruhestandStmk (geb : Datum) : Option Datum :=
  match ruhestandMonatsende geb with
  | some e => if Datum.lt e fassungBeginn then none else some e
  | none => none

/-- Das Ende für einen Stichtag `stichtag`: vor dem Beginn der Fassung (13. Juni 2026) `none`, sonst `ruhestandStmk`. -/
def ruhestandStmkAm (stichtag geb : Datum) : Option Datum :=
  if Datum.lt stichtag fassungBeginn then none else ruhestandStmk geb

/-! ## Sätze -/

/-- Das Ende liegt immer am letzten Tag des Monats (wo das Modell ein Ende nennt). -/
theorem stmk_ende_monatsletzter (geb e : Datum) (h : ruhestandMonatsende geb = some e) :
    e.tag = Datum.tageImMonat e.jahr e.monat := by
  unfold ruhestandMonatsende Vollendung.eindeutig at h
  split at h
  · rw [← Option.some.inj h]
    rfl
  · cases h

/-- Wer am 15. Juni 1961 geboren ist, geht mit Ablauf des 30. Juni 2026 in den Ruhestand. -/
example : ruhestandStmk ⟨1961, 6, 15⟩ = some ⟨2026, 6, 30⟩ := by decide

/-- Wer am 1. Juni 1961 geboren ist, hat kein eindeutiges Ende: Geburtstag und Vortag liegen in verschiedenen Monaten. -/
example : ruhestandStmk ⟨1961, 6, 1⟩ = none := by decide

/-- Wer am 15. Juni 1960 geboren ist, hat sein Ende im Juni 2025, also vor der Fassung ab 13. Juni 2026: `none`. -/
example : ruhestandStmk ⟨1960, 6, 15⟩ = none := by decide

/-- Der Monat des 65. Geburtstags ist der Geburtsmonat; nur das Jahr ändert sich. -/
example : ruhestandMonatsende ⟨1961, 3, 10⟩ = some ⟨2026, 3, 31⟩ := by decide

end AustrianLawLean.StmkLVwG.Ruhestand
