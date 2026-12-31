import AustrianLawLean.NoeGemeindeAbgabentarif.Berechnung

/-!
# NÖ Gemeinde-Verwaltungsabgabentarif: die Rundungsregel des § 2 Abs 5 und die Tarife 2026 und 2027

Keine Rechtsauskunft. Siehe README.

Fassung: § 2 Abs 5 NÖ Landes- und Gemeinde-Verwaltungsabgabengesetz (`LNO40063399`); Tarife wie in `Tarif`.

Zitate (Wortlaut RIS, § 2 Abs 5): „Der Tarif und die in Abs. 1 angeführten Beträge verändern sich ab 1. Jänner 2024 jährlich mit
Beginn eines jeden Kalenderjahres“; Rundung: „bis € 10,– auf 5 Cent,“ „bis € 50,– auf 10 Cent,“ „bis € 100,– auf 50 Cent und“
„über € 100,– auf ganze Euro“ „abzurunden und von der Landesregierung im Landesgesetzblatt kundzumachen. Der ungerundete, zwei
Kommastellen umfassende Betrag bildet die Ausgangsbasis für die nächste Valorisierung.“

## Geltungsbeginn

§ 2 Abs 5 in der Fassung vom 8. 11. 2022 (LGBl. Nr. 70/2022) verändert die Beträge ab 1. 1. 2024; vor diesem Tag liefert
`abrundenAm` nichts. Die Fassung des § 2 davor ist nicht modelliert.

## Befunde

* **Jeder feste Betrag beider Tarife liegt auf dem Raster der Rundungsregel** (`ansaetze_auf_raster`).
* **2027 passt zu 2026 unter einem gemeinsamen Faktor:** Mit dem Faktor 1,032 (nahe dem Verhältnis der Höchstbeträge, 1.462 zu
  1.417 Euro) gibt es für jede gleich bezeichnete Post ungerundete Ausgangsbeträge, die auf beide kundgemachten Beträge führen
  (`tarife_vereinbar`). Die ungerundeten Beträge und der Verbraucherpreisindex sind nicht kundgemacht; der Satz ist eine Probe auf
  Widersprüche, keine Nachrechnung.

## Rechtsprechung

Siehe `Berechnung`; zur Rundung des § 2 Abs 5 ist keine Entscheidung modelliert.

## Nicht modelliert

* Der Verbraucherpreisindex und die ungerundeten Beträge; Tarifposten, die durch Verordnung neu geschaffen oder geändert wurden
  (Abs 5 letzter Satz).
-/

-- Modultabelle: § 2 Abs 5 NÖ LGVwAbgG: Abrundung auf 5, 10, 50 Cent und ganze Euro, Tarife 2026 und 2027 auf Raster und gemeinsamen Faktor geprüft | `abrunden_le`, `ansaetze_auf_raster`, `tarife_vereinbar`

namespace AustrianLawLean.NoeGemeindeAbgabentarif

open Grundlagen (Datum)

/-- Die Rundungsstufe des § 2 Abs 5 in Cent nach der Höhe des ungerundeten Betrags.

    @key 20000568/p2/abs5 -/
def stufe (cent : Nat) : Nat :=
  if cent ≤ 1000 then 5 else if cent ≤ 5000 then 10 else if cent ≤ 10000 then 50 else 100

/-- Abrunden nach § 2 Abs 5: immer nach unten auf die Stufe. -/
def abrunden (cent : Nat) : Nat := cent / stufe cent * stufe cent

/-- Abrunden bei einer Valorisierung zum Tag `stichtag`; vor dem 1. 1. 2024 gibt es sie nach dieser Fassung nicht. -/
def abrundenAm (stichtag : Datum) (cent : Nat) : Option Nat :=
  if stichtag.lt ⟨2024, 1, 1⟩ then none else some (abrunden cent)

example : abrundenAm ⟨2027, 1, 1⟩ 1009 = some 1000 ∧ abrundenAm ⟨2023, 12, 31⟩ 1009 = none := by decide

/-- **Satz:** Abrunden erhöht nie und nimmt weniger als eine Stufe weg. -/
theorem abrunden_le (n : Nat) : abrunden n ≤ n ∧ n < abrunden n + stufe n := by
  have h : 0 < stufe n := by
    unfold stufe
    split
    · omega
    split
    · omega
    split <;> omega
  unfold abrunden
  have h1 := Nat.div_add_mod n (stufe n)
  have h2 := Nat.mod_lt n h
  rw [Nat.mul_comm] at h1
  omega

/-- Stufengrenzen: 10 Euro noch auf 5 Cent, darüber auf 10 Cent; 100 Euro noch auf 50 Cent, darüber auf ganze Euro. -/
example : abrunden 1000 = 1000 ∧ abrunden 999 = 995 ∧ abrunden 1009 = 1000 ∧ abrunden 1019 = 1010 ∧ abrunden 5009 = 5000 ∧
    abrunden 5049 = 5000 ∧ abrunden 5099 = 5050 ∧ abrunden 10049 = 10000 ∧ abrunden 10099 = 10000 ∧ abrunden 10199 = 10100 := by
  decide
example : abrunden 1009 ≤ 1009 := (abrunden_le 1009).1

/-- Die festen Beträge eines Jahres. -/
def festeBetraege (j : Jahr) : List Nat := allePosten.filterMap (ansatz j)

/-- **Satz:** Jeder feste Ansatz beider Tarife, die Mindest- und Höchstbeträge eingeschlossen, ist ein Vielfaches der
    Rundungsstufe seiner Höhe. -/
theorem ansaetze_auf_raster (j : Jahr) :
    (festeBetraege j ++ [hoechstbetrag j, mindest29 j, mindest37 j, hoechstens17b j]).all (fun n => abrunden n == n) = true := by
  cases j <;> decide

/-- Zwei Beträge vertragen sich mit dem Faktor `q` Tausendstel: Es gibt ungerundete Beträge `u26` in `[a, a + stufe a)` und
    `u27 = q/1000 · u26` in `[b, b + stufe b)`. -/
def vereinbar (q a b : Nat) : Bool :=
  decide (a * q < (b + stufe b) * 1000) && decide (b * 1000 < (a + stufe a) * q)

/-- Die Posten, die in beiden Tarifen denselben Gegenstand bezeichnen: alle außer 30 bis 32. -/
def gleichbezeichnet : List Post := allePosten.filter fun p => p != .tp30 && p != .tp31 && p != .tp32

/-- **Satz:** Ein und derselbe Faktor 1,032 führt bei jeder gleich bezeichneten Post und bei den Mindest- und Höchstbeträgen vom
    Betrag 2026 auf den Betrag 2027 (jeweils mit passenden ungerundeten Ausgangsbeträgen). -/
theorem tarife_vereinbar :
    gleichbezeichnet.all (fun p => match ansatz .j2026 p, ansatz .j2027 p with
      | some a, some b => vereinbar 1032 a b
      | _, _ => false) = true ∧
    vereinbar 1032 (mindest29 .j2026) (mindest29 .j2027) = true ∧ vereinbar 1032 (mindest37 .j2026) (mindest37 .j2027) = true ∧
    vereinbar 1032 (hoechstens17b .j2026) (hoechstens17b .j2027) = true ∧
    vereinbar 1032 (hoechstbetrag .j2026) (hoechstbetrag .j2027) = true := by decide

/-- Die Probe ist nicht leer: Ein Betrag 2027 von 12,00 Euro zu 11,20 Euro 2026 wäre zu hoch, 11,20 Euro zu niedrig. -/
example : vereinbar 1032 1120 1160 = true ∧ vereinbar 1032 1120 1200 = false ∧ vereinbar 1032 1120 1120 = false := by decide

end AustrianLawLean.NoeGemeindeAbgabentarif
