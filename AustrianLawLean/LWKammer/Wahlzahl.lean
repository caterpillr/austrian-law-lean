/-!
# Wahlzahl und Mandatsverteilung in den Wahlordnungen der Landarbeiter- und Landwirtschaftskammern (gemeinsamer Baustein)

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026, CC BY 4.0. Die Methode steht in zwei Wahlordnungen
inhaltsgleich, so dass sie hier einmal gebaut ist:
* NÖ Landarbeiterkammer-Wahlordnung (Gesetzesnummer `20001043`): § 60 Abs 1 bis 3 (`LNO40011830`) mit 40 Mandaten nach § 59;
* Oö. Landwirtschaftskammerwahlordnung 1973 (Gesetzesnummer `10000102`): § 39 Abs 2 bis 5 (`LOO12001241`) mit 35 Mandaten nach § 39 Abs 3.

Zitate (wörtlich aus dem RIS):
* **NÖ § 60 Abs 1 Satz 2** (`LNO40011830`): „Als Wahlzahl gilt die Zahl, welche in der Reihe die sovielte ist, als Mandate zu vergeben sind.“
* **NÖ § 60 Abs 1 Satz 1, Teil 2** (`LNO40011830`): „Unter jede Parteisumme wird zunächst die Hälfte geschrieben, dann das Drittel, das Viertel, das Fünftel und nach Bedarf die weiter folgenden Teilzahlen.“
* **NÖ § 60 Abs 2** (`LNO40011830`): „Auf jede Parteiliste entfallen so viele Mandate, als die Wahlzahl in der Summe der für den Wahlvorschlag abgegebenen gültigen Stimmen enthalten ist. Haben nach dieser Berechnung mehrere Wahlvorschläge den gleichen Anspruch auf ein Mandat, so entscheidet für die Zuteilung dieses Mandates das vom Vorsitzenden der Landeswahlbehörde zu ziehende Los.“
* **NÖ § 60 Abs 3** (`LNO40011830`): „Wenn die Summe der für eine Parteiliste abgegebenen gültigen Stimmen die Wahlzahl nicht erreicht, so werden sie bei Zuteilung eines Mandates nicht berücksichtigt.“
* **Oö § 39 Abs 2** (`LOO12001241`): „Die Wahlzahl wird in der Weise errechnet, daß die Summen der für jede Wählergruppe abgegebenen gültigen Stimmen (Wählergruppensummen) nach ihrer Größe geordnet nebeneinandergeschrieben werden und unter jede dieser Wählergruppensummen die Hälfte, darunter das Drittel, das Viertel usw. geschrieben wird.“
* **Oö § 39 Abs 3** (`LOO12001241`): „Als Wahlzahl gilt die Zahl, welche der Größenordnung nach die fünfunddreißigste ist.“
* **Oö § 39 Abs 4 und 5** (`LOO12001241`): „Jede der Wählergruppen hat Anspruch auf soviele Mandate, als die ermittelte Wahlzahl in ihrer Wählergruppensumme enthalten ist.“ „Wenn mehrere Wählergruppen auf ein Mandat denselben Anspruch haben, so entscheidet das Los, das vom jüngsten Mitglied der Hauptwahlbehörde zu ziehen ist.“

## Geltungsbeginn

Die Methode hat keinen eigenen Geltungsbeginn: die Wahlordnungen rufen sie mit ihrer Fassung auf (NÖ § 60 seit 1. Jänner 2015
unverändert, Oö § 39 seit 1973 unverändert). `NOeLAKWO.Wahl.mandateAm` nimmt den Wahltag entgegen, `OoeLWKWO.Wahl.mandateAm`
keinen (§ 39 seit 1973 unverändert).

Die Methode ist die Lesart der Wortfolge, die das Modell rechnet: Die Wahlzahl ist die `n`-größte Zahl unter allen Summen und
Teilzahlen `s / k` mit `k ≤ n`. Dass `k ≤ n` genügt, folgt daraus, dass die Teilzahlen `s / 1, …, s / (k − 1)` einer Partei alle größer
oder gleich `s / k` sind: Mit `k > n` läge `s / k` nicht unter den ersten `n` Zahlen. Die Anzahl der Mandate einer Partei ist
`⌊s · wk / ws⌋` für die Wahlzahl `ws / wk`.

**Gleichstand (Los).** Die Mandate ergeben genau `n`, wenn an der Wahlzahl kein Gleichstand besteht. Gibt es mehr Mandate als `n`
(mehrere Zahlen gleich der Wahlzahl), entscheidet das Los; das Modell antwortet `none` („nicht bestimmt“), nie mit einer Zuteilung.
Wer das Los zieht, ist nicht Teil des Modells.

**Annahmen.** Die Summen sind gültige Stimmen je Liste. Ungültige Stimmen, Stimmzahlen unter der Wahlzahl und die Zahl der Mandate
(40 bzw. 35) sind Eingaben. Das Modell prüft die Gesamtsumme nicht; das ist Sache der Ermittlung (NÖ § 57, Oö § 38).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60, 61 NÖ LAK-WO; § 39 Oö LWKWO (Wahlzahl und Mandate) | `beispiel_drei_mandate`, `beispiel_gleichstand`, `beispiel_grenze_wahlzahl`

namespace AustrianLawLean.LWKammer.Wahlzahl

/-- Ein Bruch `(zähler, nenner)` steht für `zähler / nenner`; der Nenner ist die Teilzahl `k`. -/
abbrev Bruch := Nat × Nat

/-- Die Teilzahlen einer Parteisumme `s`: `s / 1`, `s / 2`, …, `s / n` (NÖ § 60 Abs 1; Oö § 39 Abs 2). -/
def teilzahlen (n s : Nat) : List Bruch := (List.range n).map fun j => (s, j + 1)

/-- `a` steht vor `b` in der absteigend geordneten Reihe, wenn `a ≥ b` (ganzzahlig über Kreuzmultiplikation, ohne Rundung). -/
def vorher (a b : Bruch) : Bool := b.1 * a.2 ≤ a.1 * b.2

/-- Einfügen in eine absteigend geordnete Liste von Brüchen. -/
def einfuegen (x : Bruch) : List Bruch → List Bruch
  | [] => [x]
  | y :: ys => if vorher x y then x :: y :: ys else y :: einfuegen x ys

/-- Die Brüche absteigend geordnet. -/
def absteigend : List Bruch → List Bruch
  | [] => []
  | x :: xs => einfuegen x (absteigend xs)

/-- Die Wahlzahl (NÖ § 60 Abs 1; Oö § 39 Abs 3): die `n`-größte Zahl unter allen Summen und ihren Teilzahlen.
`none` bei `n = 0` oder ohne Parteisummen. -/
def wahlzahl (n : Nat) (summen : List Nat) : Option Bruch :=
  if n = 0 then none else (absteigend (summen.flatMap (teilzahlen n)))[n - 1]?

/-- Mandate je Partei (NÖ § 60 Abs 2 und 3; Oö § 39 Abs 4): `⌊s · wk / ws⌋` für die Wahlzahl `ws / wk`.
`none`, wenn die Mandate nicht genau `n` ergeben, also bei einem Gleichstand an der Wahlzahl (das Los entscheidet, Modell bestimmt nichts),
und bei der Wahlzahl 0. -/
def mandate (n : Nat) (summen : List Nat) : Option (List Nat) :=
  match wahlzahl n summen with
  | none => none
  | some (ws, wk) =>
    if ws = 0 then none
    else
      let ms := summen.map fun s => s * wk / ws
      if ms.foldl (· + ·) 0 = n then some ms else none

/-- Wenn das Modell Mandate ausgibt, sind es genau `n`: die Summe der Mandate ist die Zahl der zu vergebenden Mandate. -/
theorem mandate_summe (n : Nat) (summen ms : List Nat) (h : mandate n summen = some ms) :
    ms.foldl (· + ·) 0 = n := by
  unfold mandate at h
  split at h
  · cases h
  · split at h
    · cases h
    · dsimp only at h
      split at h
      · rename_i hsum
        cases h
        exact hsum
      · cases h

/-- Beispiel (NÖ § 60; Oö § 39): drei Mandate bei 100, 60 und 30 Stimmen. Geordnet 100, 60, 50 (100/2), 33⅓, 30, 30, …; die dritte Zahl ist
die Wahlzahl 50. Die Mandate sind 2 (100 : 50), 1 (60 : 50) und 0 (30 : 50). -/
theorem beispiel_drei_mandate : mandate 3 [100, 60, 30] = some [2, 1, 0] := by decide

/-- Beispiel Gleichstand (NÖ § 60 Abs 2 Satz 2; Oö § 39 Abs 5): zwei Mandate bei 60, 30 und 30 Stimmen. Die zweite Zahl ist 30, und beide
Listen mit 30 haben Anspruch auf eines der beiden Mandate; das Modell gibt `none`, weil das Los entscheidet. -/
theorem beispiel_gleichstand : mandate 2 [60, 30, 30] = none := by decide

/-- Grenze an der Wahlzahl: bei einem Mandat und 10 und 5 Stimmen ist 10 die Wahlzahl; die Liste mit 10 Stimmen erhält das Mandat,
die mit 5 Stimmen nichts (NÖ § 60 Abs 3). -/
theorem beispiel_grenze_wahlzahl : mandate 1 [10, 5] = some [1, 0] := by decide

/-- Gleichstand auch dort, wo zwei Listen die Wahlzahl genau gleich erreichen (Los): 1 Mandat bei 10 und 10 Stimmen. -/
theorem beispiel_gleichstand_zwei_listen : mandate 1 [10, 10] = none := by decide

/-- Ein Gleichstand zwischen einer Summe und der Teilzahl einer anderen (100 und 50 Stimmen, zwei Mandate): Die Wahlzahl 50 ist für
beide Listen zugleich erreichbar (100/2 und 50/1), das Modell gibt `none`. -/
theorem beispiel_gleichstand_teilzahl : mandate 2 [100, 50] = none := by decide

end AustrianLawLean.LWKammer.Wahlzahl
