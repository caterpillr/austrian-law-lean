import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Steiermärkisches Landesverwaltungsgerichtsgesetz: Ruhestand der Landesverwaltungsrichter mit 65 (§ 34 Abs 2 Z 6)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000339, geltende Fassung am 30. Dezember 2026. § 34 steht in LST40036207, seit
13. Juni 2026. Die Fassung davor (1. Jänner 2014 bis 12. Juni 2026) hat in Abs 2 Z 6 denselben Wortlaut
(im Vergleich des Textes gelesen); die Novelle LGBl. Nr. 53/2026 änderte nach § 44a Abs 7 die Z 3, nicht die Z 6. Das Modell gilt
deshalb ab dem 1. Jänner 2014, dem Beginn des Gesetzes; vor diesem Tag gibt es kein Ende. Die RIS-Anmerkung nennt die
Änderungsgesetze LGBl. Nr. 175/2013 und LGBl. Nr. 53/2026. Die spätere Novelle LGBl. Nr. 103/2026 (ausgegeben am
10. Dezember 2026, im Landesgesetzblatt gelesen) ändert ab 11. Dezember 2026 §§ 13a, 19, 20, 26 und 39, nicht § 7 und § 34.

## Quellen

Art 134 Abs 7 B-VG (Wortlaut nach VfGH G 396/2018, ECLI:AT:VFGH:2019:G396.2018, und G 29/2018 ua, ECLI:AT:VFGH:2018:G29.2018): »… dass die Altersgrenze, mit deren Erreichung die Mitglieder der Verwaltungsgerichte der Länder in den dauernden Ruhestand treten oder ihr Dienstverhältnis endet, durch Landesgesetz bestimmt wird.« Die Altersgrenze steht also im Landesgesetz; die Verfassung nennt sie nicht.

§ 34 Abs 2 Z 6 erster Satz: „Landesverwaltungsrichterinnen/Landesverwaltungsrichter treten mit Ablauf des Monats, in dem sie das 65. Lebensjahr vollendet haben, in den Ruhestand.“
§ 34 Abs 2 Z 6 dritter Satz: „Eine amtswegige Versetzung in den Ruhestand gemäß § 143 Stmk. L-DBR ist ausgeschlossen.“
§ 7 Abs 1 Z 3: das Amt endet ‚mit der Versetzung oder dem Übertritt in den Ruhestand‘.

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
`ruhestandStmk` gibt das Ende ab dem 1. Jänner 2014. Beispiele und Sätze unten.

## Nicht modelliert

* Die Dienstunfähigkeitsversetzung (§ 34 Abs 2 Z 6 zweiter Satz, § 141 Stmk. L-DBR): Verfahren.
* § 7 Abs 1 Z 1, 2 und 4, Abs 2 und 3 (Tod, Auflösung des Dienstverhältnisses, Enthebung, einstweilige Enthebung): keine Altersregel.
* Die Besoldung (§ 35, Gehaltsklasse 17) und das Dienstrecht nach dem Stmk. L-DBR, auf das § 34 Abs 1 verweist.
* Die Fassungen vor 2014 gibt es nicht (das Gesetz beginnt mit 2014).

## Rechtsprechung

RIS-Suche am 30. Dezember 2026 (Vwgh, ‚Landesverwaltungsrichter Altersgrenze Steiermark‘): keine Treffer. Zur verfassungsrechtlichen Grundlage siehe Quellen (Art 134 Abs 7 B-VG).

## Stand der Suche

Keine Entscheidung zur Altersgrenze gelesen.

## Stellen

@nicht-modelliert 20000339/p34/abs1: Verweis auf das Dienstrecht; keine eigene Regel.
@nicht-modelliert 20000339/p34/abs2/satz1-2: Einleitung zu den Maßgaben.
@nicht-modelliert 20000339/p34/abs2/z1-5: Definitivstellung, Nebentätigkeit, Vorrückungsstichtag, Urlaub, Dienstreisen; keine Altersregel.
@key 20000339/p34/abs2/z6/satz1
@nicht-modelliert 20000339/p34/abs2/z6/satz2-6: Dienstunfähigkeit, amtswegige Versetzung und Fassungsanmerkung; keine Altersberechnung.

-/
-- Modultabelle: § 34 Abs 2 Z 6, § 7 Abs 1 Z 3 Stmk LVwGG | `ruhestandStmk`, `stmk_ende_monatsletzter`

namespace AustrianLawLean.StmkLVwG.Ruhestand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Der Beginn des Gesetzes (1. Jänner 2014); der Wortlaut von Abs 2 Z 6 ist in beiden Fassungen gleich. -/
def fassungBeginn : Datum := ⟨2014, 1, 1⟩

/-- § 34 Abs 2 Z 6: Ende des Monats, in dem das 65. Lebensjahr vollendet wird. Beide Lesarten (`Vollendung.Lesart`)
müssen denselben Monat ergeben, sonst `none`. -/
def ruhestandMonatsende (geb : Datum) : Option Datum :=
  Vollendung.eindeutig (fun l => Kuendigungstermin.monatsende (Vollendung.tag l geb 65))

/-- Die Regel nach § 34 Abs 2 Z 6. Ein Ende vor dem Beginn des Gesetzes (1. Jänner 2014) gibt es nicht: `none`. -/
def ruhestandStmk (geb : Datum) : Option Datum :=
  match ruhestandMonatsende geb with
  | some e => if Datum.lt e fassungBeginn then none else some e
  | none => none

/-- Das Ende für einen Stichtag `stichtag`: vor dem 1. Jänner 2014 `none`, sonst `ruhestandStmk`. -/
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

/-- Wer am 15. Juni 1960 geboren ist, geht mit Ablauf des 30. Juni 2025 in den Ruhestand. -/
example : ruhestandStmk ⟨1960, 6, 15⟩ = some ⟨2025, 6, 30⟩ := by decide

/-- Der Monat des 65. Geburtstags ist der Geburtsmonat; nur das Jahr ändert sich. -/
example : ruhestandMonatsende ⟨1961, 3, 10⟩ = some ⟨2026, 3, 31⟩ := by decide

end AustrianLawLean.StmkLVwG.Ruhestand
