import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Landwirtschaftskammer-Wahlordnung 2018: Wahlzahl und Mandatsverteilung (§§ 67, 74 NÖ LWO 2018)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 31. Dezember 2026 (Gesamtfassung), CC BY 4.0.
NÖ Landwirtschaftskammer-Wahlordnung 2018 (Gesetzesnummer `20001219`). Dokumentnummern (RIS, `LNO…`): § 67 `LNO40037560`,
§ 74 `LNO40037567`, § 84 `LNO40037577`. Die Paragraphen 66 bis 79 haben im RIS je nur eine Fassung, seit dem
24. Oktober 2019; für eine Wahl vor diesem Tag gilt das Modell nicht (Geltungsbeginn unten).

Zitate (wörtlich):
* **§ 67 Abs 2 (Bezirkswahlbehörde):** „Die zu vergebenden Mandate sind auf Grund der Wahlzahl auf die Parteilisten zu verteilen.“
* **§ 67 Abs 3 (Wahlzahl):** „Als Wahlzahl gilt die Zahl, welche in der Reihe die sovielte ist, als die Zahl der zu besetzenden Stellen für die Bezirksbauernkammer beträgt.“
* **§ 67 Abs 4 (Mandate je Partei):** „Jede Partei erhält so viele Mandate für die Bezirksbauernkammer, als die Wahlzahl (Abs. 3) in ihrer Parteisumme enthalten ist.“
* **§ 74 Abs 1 (Sperrklausel):** „Parteien, die weniger als 4 % der abgegebenen gültigen Stimmen erhalten haben, haben keinen Anspruch auf die Zuweisung von Mandaten in die Landes-Landwirtschaftskammer.“
* **§ 74 Abs 4 (Wahlzahl des Landes):** „Als Wahlzahl gilt die Zahl, welche in der Reihe die sovielte ist, als die Zahl der zu besetzenden Stellen für die Landes-Landwirtschaftskammer beträgt.“
* **§ 74 Abs 5 (Gleichstand):** „Wenn nach dieser Berechnung zwei oder mehrere Parteien auf ein Mandat den gleichen Anspruch haben, so entscheidet das Los, das von dem an Jahren jüngsten Mitglied der Landeswahlbehörde zu ziehen ist.“
* **§ 84 Abs 1 (Fristen):** „Der Beginn und Lauf einer in diesem Gesetz vorgesehenen Frist wird durch Sonn- oder andere öffentliche Ruhetage nicht behindert.“

## Geltungsbeginn

Die §§ 67 und 74 gelten in der Fassung seit dem 24. Oktober 2019 (RIS: eine Fassung, keine frühere). § 89 Abs 1 knüpft die Anwendung an eine Ausschreibung; ob sie zusätzlich verlangt ist, ist nicht geprüft und steht offen.
Die Funktionen `mandateAm` und `landesMandateAm`
nehmen den Wahltag und geben vor dem 24. Oktober 2019 `none` (das Modell kennt die frühere Ordnung nicht); die reinen Funktionen
`mandate` und `landesMandate` gelten nur für eine Wahl in der Fassung seit diesem Tag.

## Rechtsprechung

Abgefragt im RIS (Rechtssätze; Norm ‚Landwirtschaftskammer-Wahlordnung‘ und „Landwirtschaftskammer“ bei Vfgh, Vwgh, Justiz
und Lvwg, Suchwort „Wahlzahl“ bei Vfgh und Vwgh): keine Entscheidung, die die Wahlzahl, die Mandatsverteilung oder die
Sperrklausel dieser Ordnung auslegt. Die beiden Lvwg-Treffer (LVwG-W-11/001-2015, § 25) betreffen das Wählerverzeichnis
und sind hier nicht modelliert. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Die Wahlzahl ist eine Teilzahl der Parteisummen (`mandate`, `noe_beispiel_bezirk`):** Mit drei Sitzen und den Summen 100, 60, 30
  ist die Wahlzahl 50 (die halbe Summe der ersten Partei), und es werden 2, 1 und 0 Mandate verteilt, insgesamt drei.
* **Die Sperrklausel ist exakt (`noe_sperrklausel_iff`):** Eine Partei mit genau 4 % der gültigen Stimmen erreicht sie, eine mit
  einer Stimme weniger nicht (`noe_sperrklausel_grenze`). Im Land wirkt sie vor der Wahlzahl (§ 74 Abs 4: nur die Parteien nach
  Abs 3 Z 5 zählen): eine Partei darunter erhält kein Mandat (`landesMandate`; mit Datum: `landesMandateAm`).
* **Gleichstand ergibt kein Ergebnis (`noe_beispiel_gleichstand`):** Bei drei Sitzen und den Summen 70, 30, 30 haben die beiden
  Parteien mit 30 denselben Anspruch auf den dritten Sitz. Das Modell gibt `none` zurück: das Ergebnis ist offen, bis das Los entschieden hat.

## Annahmen (Lesarten)

(1) Die Teilzahlen sind die Brüche `s / k` (Hälfte, Drittel, …), gerechnet ohne Rundung: Verglichen wird mit Kreuzmultiplikation,
weil der Gesetzestext die Teilzahlen als Zahlen nebeneinander schreibt. (2) Die Wahlzahl ist die `n`-größte Zahl der Liste aller
Parteisummen und Teilzahlen (absteigend, `n` ist die Zahl der zu besetzenden Stellen; `n` ist eine Eingabe. § 1 nennt 36 Mitglieder
für die Landes-Landwirtschaftskammer und 15 bis 46 je Bezirkskammer; das Modell prüft das nicht, die kleinen Zahlen in den Beispielen sind Rechenbeispiele). Teilzahlen über `n` hinaus braucht man nicht. (3) Die Mandatszahl je Partei ist
`⌊s / w⌋ = ⌊s · k / w_s⌋` mit der Wahlzahl `w = w_s / k` (Zähler `w_s`, Nenner `k`), also die Zahl der Teilzahlen, die die Wahlzahl erreicht.
(4) `mandate` gibt nur ein Ergebnis, wenn die Summe der Mandate genau `n` ist. Ist sie größer (Gleichstand, § 74 Abs 5 Satz 2 bzw.
§ 67 Abs 4 Satz 2), verlangt der Text ein Los; das Modell gibt dann `none` zurück, auch für die unstrittigen Mandate (das Los selbst liegt außerhalb des Modells). (5) Die Sperrklausel nimmt die
abgegebenen gültigen Stimmen als Nenner (`gesamt`). `landesMandate` gibt `none` zurück, wenn `gesamt` nicht die Summe aller Parteisummen ist
(Parteien unter 4 % gehören dazu).

## Nicht modelliert

§ 67 Abs 1 (Prüfung der örtlichen Ergebnisse und Mitteilung an die Landeswahlbehörde), § 68 (Zuweisung der Mandate in der
Reihenfolge des Wahlvorschlags, Ersatzmitglieder: Reihenfolge nach § 68 Abs 2), § 69 bis § 73 (Niederschriften, Verlautbarung,
vorläufige Ermittlung, Mitteilungen, Ausweisung nach Bezirken), § 74 Abs 2 und 3 (Feststellungen der Landeswahlbehörde als
Liste), § 75 bis § 79 (Zuweisung der Mandate an die Bewerber, Einspruch in drei Tagen nach der Verlautbarung nach § 77,
Ersatzmitglieder, Ergänzungsvorschlag in 14 Tagen nach § 79 mit Stichtag 1. Jänner des Jahres der Zustellung nach § 79 Abs 3);
das Los selbst (bei Gleichstand gibt es kein Ergebnis, auch keine Eingabe dafür); die Wahlvorschläge (§§ 28 bis 36), die
Wählerverzeichnisse und die Wahlkarte (§§ 16 bis 27, 43 bis 44), die Stimmabgabe (§§ 37 bis 60), die Ungültigkeit einzelner
Stimmzettel (§ 60, Eingabe der Stimmenzahl). § 84: die Fristen dieses Gesetzes werden von Sonn- und Ruhetagen nicht gehemmt; das
Abs 1 sagt, dass Beginn und Lauf durch Sonn- und Ruhetage nicht behindert werden und dass die Behörden für einen Fristablauf an
solchem Tag vorsorgen; ob das Ende verschoben wird, sagt der Wortlaut nicht ausdrücklich (ein Schluss, nicht modelliert). Die Frist selbst
wird in diesem Modell nicht gerechnet. § 36 Abs 1 und 2 (nur ein Wahlvorschlag: keine Ermittlung) ist ebenfalls nicht modelliert.
-/

namespace AustrianLawLean.NOeLWO.Ermittlung

open AustrianLawLean.Grundlagen

/-- Ein Bruch `(zähler, nenner)` steht für `zähler / nenner`; der Nenner ist die Teilzahl `k`. -/
abbrev Bruch := Nat × Nat

/-- Die Teilzahlen einer Parteisumme `s` nach § 67 Abs 3 bzw. § 74 Abs 4: `s / 1`, `s / 2`, …, `s / n`
    (die Parteisumme, ihre Hälfte, ihr Drittel usw.). Mehr als `n` Teilzahlen braucht man nicht. -/
def teilzahlen (n s : Nat) : List Bruch := (List.range n).map fun j => (s, j + 1)

/-- `a` steht vor `b`, wenn `a ≥ b`; ganzzahlig über Kreuzmultiplikation, ohne Rundung. -/
def vorher (a b : Bruch) : Bool := b.1 * a.2 ≤ a.1 * b.2

/-- Einfügen in eine absteigend geordnete Liste von Brüchen. -/
def einfuegen (x : Bruch) : List Bruch → List Bruch
  | [] => [x]
  | y :: ys => if vorher x y then x :: y :: ys else y :: einfuegen x ys

/-- Die Brüche absteigend geordnet. -/
def absteigend : List Bruch → List Bruch
  | [] => []
  | x :: xs => einfuegen x (absteigend xs)

/-- Die Wahlzahl nach § 67 Abs 3 (Bezirk) bzw. § 74 Abs 4 (Land): die `n`-größte Zahl unter allen Parteisummen und
    ihren Teilzahlen (Lesart 2 im Kopf). `none` bei `n = 0` oder wenn es keine Zahl gibt. -/
def wahlzahl (n : Nat) (summen : List Nat) : Option Bruch :=
  if n = 0 then none else (absteigend (summen.flatMap (teilzahlen n)))[n - 1]?

/-- Mandate nach § 67 Abs 4 bzw. § 74 Abs 5: jede Partei erhält so viele Mandate, als die Wahlzahl `(ws, wk)` in ihrer
    Parteisumme enthalten ist, also `s · wk / ws`. `none`, wenn es keine Wahlzahl gibt, die Wahlzahl null ist oder die
    Summe nicht `n` ergibt (Gleichstand: Los nach § 67 Abs 4 Satz 2 bzw. § 74 Abs 5 Satz 2, Lesart 4 im Kopf). -/
def mandate (n : Nat) (summen : List Nat) : Option (List Nat) :=
  match wahlzahl n summen with
  | none => none
  | some (ws, wk) =>
    if ws = 0 then none
    else
      let m := summen.map fun s => s * wk / ws
      if m.foldr (· + ·) 0 = n then some m else none

/-- Anspruch auf Mandate in die Landes-Landwirtschaftskammer (§ 74 Abs 1): die Partei hat mindestens 4 % der gültigen
    Stimmen `gesamt`, also `gesamt ≤ 25 · s` (Bruch `4 % = 1/25`). -/
def sperrklausel (gesamt s : Nat) : Bool := gesamt ≤ 25 * s

/-- Die Verteilung in die Landes-Landwirtschaftskammer nach § 74 Abs 3 Z 5 bis Abs 5: Parteien unter der Sperrklausel gehen
    mit null Stimmen in die Wahlzahl ein und erhalten daher kein Mandat. -/
def landesMandate (n gesamt : Nat) (summen : List Nat) : Option (List Nat) :=
  if summen.foldr (· + ·) 0 = gesamt then
    mandate n (summen.map fun s => if sperrklausel gesamt s then s else 0)
  else none

/-- Schwelle exakt: die Sperrklausel gilt genau dann, wenn `4 · gesamt ≤ 100 · s`, also mindestens 4 % der Stimmen. -/
theorem noe_sperrklausel_iff (gesamt s : Nat) : sperrklausel gesamt s = true ↔ 4 * gesamt ≤ 100 * s := by
  unfold sperrklausel
  simp only [decide_eq_true_eq]
  omega

/-- Grenzfall an beiden Seiten: 4 von 100 Stimmen genügen, 3 nicht. -/
theorem noe_sperrklausel_grenze : sperrklausel 100 4 = true ∧ sperrklausel 100 3 = false := by
  decide

/-- Beispiel Bezirk (§ 67): drei Sitze, Summen 100, 60, 30. Die Wahlzahl ist 50 (die Hälfte der größten Summe),
    die Mandate sind 2, 1 und 0; zusammen drei. -/
theorem noe_beispiel_bezirk : mandate 3 [100, 60, 30] = some [2, 1, 0] := by
  decide

/-- Gleichstand (§ 67 Abs 4 Satz 2): drei Sitze, Summen 70, 30, 30. Zwei Parteien haben den gleichen Anspruch auf den
    dritten Sitz; das Modell gibt kein Ergebnis, bis das Los entschieden hat. -/
theorem noe_beispiel_gleichstand : mandate 3 [70, 30, 30] = none := by
  decide

/-- Beispiel Land (§ 74): drei Sitze, gültige Stimmen 100, Parteisummen 70, 25, 4 und 1. Die Partei mit einer Stimme liegt
    unter 4 % und erhält kein Mandat; die anderen erhalten 2, 1 und 0. -/
theorem noe_beispiel_land : landesMandate 3 100 [70, 25, 4, 1] = some [2, 1, 0, 0] := by
  decide

/-- Erster Tag der Fassung, die das Modell trägt (RIS: §§ 67 und 74 seit dem 24. Oktober 2019). -/
def fassungBeginn : Datum := ⟨2019, 10, 24⟩

/-- Die Mandatsverteilung für eine Wahl am `stichtag` (im Modell der Wahltag; § 2 Abs 1 meint einen anderen Tag) (§ 67 bzw. § 74 in der Fassung seit 24. Oktober 2019): vor diesem Tag
    `none`, weil das Modell die frühere Ordnung nicht kennt; sonst `mandate`. -/
def mandateAm (stichtag : Datum) (n : Nat) (summen : List Nat) : Option (List Nat) :=
  if Datum.lt stichtag fassungBeginn then none else mandate n summen

/-- Wie `mandateAm`, für die Landes-Landwirtschaftskammer nach § 74 (Sperrklausel eingeschlossen). -/
def landesMandateAm (stichtag : Datum) (n gesamt : Nat) (summen : List Nat) : Option (List Nat) :=
  if Datum.lt stichtag fassungBeginn then none else landesMandate n gesamt summen

/-- Grenzfall vor dem Beginn: die Wahl am 23. Oktober 2019 ist nicht beurteilbar (`none`). -/
theorem noe_vor_fassung_offen :
    landesMandateAm ⟨2019, 10, 23⟩ 3 100 [70, 25, 4, 1] = none := by
  decide

/-- Grenzfall am ersten Tag: die Wahl am 24. Oktober 2019 wird nach dem Modell beurteilt. -/
theorem noe_am_fassungsbeginn :
    landesMandateAm ⟨2019, 10, 24⟩ 3 100 [70, 25, 4, 1] = some [2, 1, 0, 0] := by
  decide

/-- Widerspruch in den Eingaben: die Summe der Parteien (1 000) passt nicht zu den gültigen Stimmen (100); das Modell gibt `none`
    zurück und rechnet keine Mandate für eine Partei mit 3 %. -/
theorem noe_gesamt_widerspruch : landesMandate 36 100 [970, 30] = none := by
  decide

end AustrianLawLean.NOeLWO.Ermittlung
