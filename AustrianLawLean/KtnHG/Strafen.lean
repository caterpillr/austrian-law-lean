import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Heimgesetz (K-HG): Strafbestimmungen (§ 20)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026 (CC BY 4.0). Gesetzesnummer `10000206`. Dokumentnummer
§ 20 `LKT40017114` (seit 12. 11. 2022). Die Fassung davor (`LKT40011766`, 1. 10. 2017 bis 11. 11. 2022) hat dieselben
Beträge und dieselben Abs 2 bis 4; sie unterscheidet sich nur in der Aufzählung der Ziffer 5 der lit c (ohne § 14a). Die Fassung
zum 1. Jänner 2015 sah noch Höchststrafen von 15.000 und 7500 Euro vor.

Zitate (wörtlich nach dem RIS-Text):
* **§ 20 Abs 1 lit a K-HG:** „mit einer Geldstrafe von 3.000 Euro bis zu 30.000 Euro, im Wiederholungsfall mit einer Geldstrafe von 4.000 Euro bis zu 32.000 Euro, wer“
* **§ 20 Abs 1 lit b K-HG:** „mit einer Geldstrafe von 1.500 Euro bis zu 15.000 Euro, im Wiederholungsfall mit einer Geldstrafe von 3.000 Euro bis zu 17.500 Euro, wer“
* **§ 20 Abs 1 lit c K-HG:** „mit einer Geldstrafe von 1.000 Euro bis zu 10.000 Euro, im Wiederholungsfall mit einer Geldstrafe von 2.000 Euro bis zu 12.000 Euro, wer“
* **§ 20 Abs 2 K-HG:** „Der Versuch ist strafbar.“
* **§ 20 Abs 3 K-HG:** „Ersatzfreiheitsstrafen dürfen nicht verhängt werden.“
* **§ 20 Abs 4 K-HG:** „so endet das strafbare Verhalten erst mit der Erteilung der Bewilligung nach § 16 oder 18a, einem Betrieb entsprechend der Bewilligung, der Einhaltung der Auflagen oder der Feststellung nach § 16 Abs. 9“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Der ‚Wiederholungsfall‘ ist eine Eingabe; wann er vorliegt, sagt § 20 nicht.
(2) Die außerordentliche Milderung oder ein Absehen von der Strafe nach dem Verwaltungsstrafgesetz (etwa §§ 20, 45 VStG) ist
    nicht geprüft; die Untergrenze ist der Wortlaut.

## Geltungsbeginn

Die Funktion antwortet ab dem 1. Oktober 2017 (`LKT40011766`); davor `none`.

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026): ‚Kärntner Heimgesetz‘, VwGH (Entscheidungstexte, 44 Treffer) und LVwG, sowie ‚K-HG‘ bei den LVwG
(drei Treffer). Zu § 20:

* VwGH 4. Oktober 2021, Ra 2020/10/0158 (ECLI:AT:VWGH:2021:RA2020100158.L01), zu § 20 Abs 1 lit a Z 2 K-HG, Rechtssatz: Eine
  Bestrafung wegen des Personalstands in einem sogenannten Mischheim scheidet aus, weil die §§ 11 und 24 K-HeimV dem Betreiber
  nicht entnehmen lassen, welcher Stand zu gewährleisten ist.
* LVwG Kärnten 27. April 2015, KLVwG-1409/13/2014 (ECLI:AT:LVWGKA:2015:KLVwG.1409.13.2014), Rechtssatz: Wer ohne Bewilligung eine
  Einrichtung nach § 1 Abs 1 lit a betreibt, ist nach § 20 Abs 1 lit a Z 1 verantwortlich.
* LVwG Kärnten 4. Februar 2019, KLVwG-2363/14/2018 (ECLI:AT:LVWGKA:2019:KLVwG.2363.14.2018): Der Betrieb ohne Bewilligung ist ein
  Dauerdelikt, § 20 Abs 4 lässt es erst mit der Bewilligung enden; bei Änderung der Strafdrohung während der Tat gilt das neue
  Recht (hier Anhebung am 1. Oktober 2017).

Die Stufen rechnen nur Rahmen; ob eine Übertretungsnorm ausreichend bestimmt ist, ist nicht modelliert (Vorbehalt aus Ra
2020/10/0158).

## Befunde

* **Die Untergrenze verdoppelt sich im Wiederholungsfall nicht überall gleich (`wiederholung_rahmen`):** In lit a steigt das
  Minimum von 3.000 auf 4.000 Euro, in lit b von 1.500 auf 3.000, in lit c von 1.000 auf 2.000.
* **Keine Ersatzfreiheitsstrafe (`khg_keine_ersatzfreiheitsstrafe`).**

## Nicht modelliert

Die einzelnen Ziffern der lit a bis c (die Zuordnung der Tat ist Eingabe `Stufe`), das Verwaltungsstrafverfahren und die
Strafbemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 K-HG (Landesrecht Kärnten) | `wiederholung_rahmen`, `khg_keine_ersatzfreiheitsstrafe`, `dauerdelikt_endet`

namespace AustrianLawLean.KtnHG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- § 20 Abs 1: Die drei Strafstufen (lit a, b, c). -/
inductive Stufe where
  | a
  | b
  | c
deriving DecidableEq

/-- Mindestens und höchstens (Euro). -/
def rahmenEuro (s : Stufe) (wiederholung : Bool) : Nat × Nat :=
  match s, wiederholung with
  | .a, false => (3000, 30000)
  | .a, true => (4000, 32000)
  | .b, false => (1500, 15000)
  | .b, true => (3000, 17500)
  | .c, false => (1000, 10000)
  | .c, true => (2000, 12000)

/-- Seit diesem Tag gelten die heutigen Beträge. -/
def giltAb : Datum := ⟨2017, 10, 1⟩

/-- § 20 ab 1. Oktober 2017: Der Rahmen zur Tat am `tat`-Tag, sonst `none`. -/
def rahmenAm (tat : Datum) (s : Stufe) (wiederholung : Bool) : Option (Nat × Nat) :=
  if Datum.lt tat giltAb then none else some (rahmenEuro s wiederholung)

example : rahmenAm ⟨2017, 9, 30⟩ .a false = none ∧ rahmenAm ⟨2017, 10, 1⟩ .a false = some (3000, 30000) := by decide +kernel

/-- **Wiederholung hebt beide Grenzen:** in jeder Stufe sind Unter- und Obergrenze im Wiederholungsfall höher. -/
theorem wiederholung_hebt (s : Stufe) :
    (rahmenEuro s false).1 < (rahmenEuro s true).1 ∧ (rahmenEuro s false).2 < (rahmenEuro s true).2 := by
  cases s <;> decide

/-- **Die Sprünge:** lit a um 1.000 Euro, lit b um 1.500, lit c um 1.000 beim Minimum. -/
theorem wiederholung_rahmen :
    rahmenEuro .a true = (4000, 32000) ∧ rahmenEuro .b true = (3000, 17500) ∧ rahmenEuro .c true = (2000, 12000) ∧
      rahmenEuro .b false = (1500, 15000) ∧ rahmenEuro .c false = (1000, 10000) := by decide

/-- Liegt ein Betrag (Euro) im Rahmen? -/
def imRahmen (s : Stufe) (wiederholung : Bool) (euro : Nat) : Bool :=
  decide ((rahmenEuro s wiederholung).1 ≤ euro ∧ euro ≤ (rahmenEuro s wiederholung).2)

/-- **Grenzen eingeschlossen:** lit a ohne Wiederholung von 3.000 bis 30.000 Euro. -/
theorem khg_rahmen_grenzen :
    imRahmen .a false 2999 = false ∧ imRahmen .a false 3000 = true ∧ imRahmen .a false 30000 = true ∧
      imRahmen .a false 30001 = false := by decide

/-- § 20 Abs 2: Auch der Versuch ist strafbar. -/
def strafbar (vollendet versucht : Bool) : Bool := vollendet || versucht

example : strafbar false true = true ∧ strafbar false false = false := by decide

/-- § 20 Abs 3: Eine Ersatzfreiheitsstrafe darf nicht verhängt werden; zulässig ist daher nur die Dauer 0. -/
def ersatzfreiheitsstrafeErlaubt (tage : Nat) : Bool := decide (tage = 0)

theorem khg_keine_ersatzfreiheitsstrafe (n : Nat) (h : 0 < n) : ersatzfreiheitsstrafeErlaubt n = false := by
  simp only [ersatzfreiheitsstrafeErlaubt, decide_eq_false_iff_not]; omega

example : ersatzfreiheitsstrafeErlaubt 0 = true ∧ ersatzfreiheitsstrafeErlaubt 1 = false := by decide

/-- § 20 Abs 4: Beim unzulässigen Betrieb (lit a Z 1 oder lit b Z 1) endet das strafbare Verhalten erst mit einem der genannten
    Ereignisse; `ereignisse`: die Tage, an denen eines davon eintrat. `none`: noch keines, das Verhalten dauert an. -/
def strafbaresVerhaltenEnde (ereignisse : List Datum) : Option Datum :=
  ereignisse.foldl (fun fr d => match fr with
    | none => some d
    | some e => some (if Datum.le d e then d else e)) none

/-- **Das frühere Ereignis zählt, und ohne eines dauert die Tat an.** -/
theorem dauerdelikt_endet :
    strafbaresVerhaltenEnde [] = none ∧ strafbaresVerhaltenEnde [⟨2026, 5, 1⟩, ⟨2026, 3, 1⟩] = some ⟨2026, 3, 1⟩ ∧
      strafbaresVerhaltenEnde [⟨2026, 3, 1⟩, ⟨2026, 5, 1⟩] = some ⟨2026, 3, 1⟩ := by decide +kernel

end AustrianLawLean.KtnHG.Strafen
