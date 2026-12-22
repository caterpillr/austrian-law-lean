/-!
# Kriegsgefangenenentschädigung: Höhe und Bezugszeitraum (§ 4 Abs 1, § 5 KGEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Kriegsgefangenenentschädigungsgesetz (KGEG), Gesetzesnummer 20001054:
§ 4 (`NOR40190433`, Fassung BGBl. I Nr. 18/2017; deren Inkrafttreten am 1. 1. 2017 nennt § 23 Abs 9), § 5 (`NOR40013646`, seit
1. 1. 2001). § 4 Abs 2 (Nicht-Einkommen) steht in diesem Modul nur als Hinweis, siehe `## Nicht modelliert`.

Zitate:

* **§ 4 Abs 1:** „Anspruchsberechtigten nach diesem Bundesgesetz gebührt zwölfmal jährlich eine monatliche Geldleistung in Höhe von
  17,50 Euro, sofern die Gefangenschaft im Sinne des § 1 mindestens drei Monate andauerte, 26,00 Euro, sofern die Gefangenschaft im
  Sinne des § 1 mindestens zwei Jahre andauerte, 34,00 Euro, sofern die Gefangenschaft im Sinne des § 1 mindestens vier Jahre
  andauerte und 43,00 Euro, sofern die Gefangenschaft im Sinne des § 1 mindestens sechs Jahre andauerte.“
* **§ 5:** „Die Leistung gebührt mit Beginn des Monates, in dem der Antrag gestellt wurde, und erlischt mit dem Ende des Monates, in
  dem der Anspruchsberechtigte verstirbt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Dauer in vollen Monaten.** Der Text unterscheidet Monate, Jahre und Stufen von Monaten; die Eingabe ist daher die Zahl der
  vollen Monate der Gefangenschaft. Ob ein angebrochener Monat zählt, sagt der Text nicht und ist nicht modelliert.
* **Unter drei Monaten** gewährt § 4 Abs 1 keine Leistung: Die unterste Stufe gilt nur, ‚sofern‘ die Gefangenschaft mindestens drei
  Monate dauerte (Lesart: eine andere Grundlage nennt das Gesetz nicht). Das Modell gibt `none` (kein Betrag), nie `0`.
* **Zeitraum des § 5:** Monatsnummern laufen fortlaufend (Jahr · 12 + Monat). Der Monat der Antragstellung und der Monat des Todes
  zählen mit.

## Befunde

* **Die Stufen sind genau an den Grenzen geschlossen (`stufen_grenzen`):** Mit 2 Monaten gibt es keinen Betrag, mit 3, 23, 24, 47,
  48, 71, 72 Monaten die Beträge der jeweiligen Stufe; der letzte Monat vor einer Stufe hat noch die untere Stufe.
* **Mit längerer Dauer sinkt der Monatsbetrag nie (`monatsbetrag_monoton`):** Ist die Gefangenschaft nicht kürzer, ist der
  Monatsbetrag nicht niedriger. Das gilt zwischen den Stufen, nicht über die Grenze von drei Monaten hinweg, weil es darunter keinen Betrag gibt.
* **Bezug genau von Antragsmonat bis zum Sterbemonat (`bezug_genau`):** Für jeden Monat gilt: Die Leistung gebührt genau dann, wenn er
  nicht vor dem Antragsmonat und nicht nach dem Sterbemonat liegt; ohne Sterbemonat ab dem Antragsmonat (`bezug_lebend`,
  ausgewiesen). Zahlenbeispiele zeigen die Randfälle (`bezug_grenzen`).

## Rechtsprechung

Abgefragt am 22. 12. 2026 (RIS-Web): Justiz und VwGH zu ‚KGEG §4‘ keine Treffer.

## Nicht modelliert

* § 4 Abs 2: Die Leistung gilt nicht als Einkommen bei Ausgleichszulagen. Das betrifft andere Gesetze; hier nicht geprüft.
* § 21 und § 21a (Antragsfristen 30. 6. 2001 und 31. 12. 2002, Rückwirkung): Übergangsrecht, abgelaufen.
* § 7 (Ersatz zu Unrecht empfangener Leistungen) und § 6 (Anzeigepflicht innerhalb von vier Wochen): nicht Teil der Höhe.
* § 15 Abs 1 Satz 1 (Leistungen sind durch Antrag geltend zu machen): Der Bezug beginnt nach § 5 mit dem Antragsmonat; ob ein Antrag
  vorliegt, ist eine Tatsache des Aufrufers und nicht geprüft.
* Zahlungen in der Vergangenheit, Valorisierung und Wechsel der Stufe während des Bezugs (der Text nennt die Dauer der Gefangenschaft,
  nicht die Dauer des Bezugs).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 1, § 5 KGEG | `stufen_grenzen`, `monatsbetrag_monoton`

namespace AustrianLawLean.KGEG.Hoehe

/-- § 4 Abs 1 KGEG: monatlicher Betrag in Cent nach der Dauer der Gefangenschaft in vollen Monaten. Die Stufen liegen bei
drei, zwei Jahren (24 Monate), vier Jahren (48 Monate) und sechs Jahren (72 Monate). `none`: unter drei Monaten gebührt
nach dem Text kein Betrag (keine Leistung). -/
def monatsbetragCent (monate : Nat) : Option Nat :=
  if 72 ≤ monate then some 4300
  else if 48 ≤ monate then some 3400
  else if 24 ≤ monate then some 2600
  else if 3 ≤ monate then some 1750
  else none

/-- **Satz (Stufen mit beiden Grenzen):** Letzter Monat vor einer Stufe und erster Monat der Stufe, für alle vier Stufen. -/
theorem stufen_grenzen :
    monatsbetragCent 2 = none ∧ monatsbetragCent 3 = some 1750 ∧
    monatsbetragCent 23 = some 1750 ∧ monatsbetragCent 24 = some 2600 ∧
    monatsbetragCent 47 = some 2600 ∧ monatsbetragCent 48 = some 3400 ∧
    monatsbetragCent 71 = some 3400 ∧ monatsbetragCent 72 = some 4300 := by
  decide

/-- **Satz (Monotonie, § 4 Abs 1):** Ist die Gefangenschaft nicht kürzer, ist der Monatsbetrag nicht niedriger. -/
theorem monatsbetrag_monoton {a b x y : Nat} (hab : a ≤ b)
    (hx : monatsbetragCent a = some x) (hy : monatsbetragCent b = some y) : x ≤ y := by
  unfold monatsbetragCent at hx hy
  iterate 9 (all_goals (try (first | split at hx | split at hy)))
  all_goals first
    | (simp only [Option.some.injEq] at hx hy; omega)
    | (simp at hx; done)
    | (simp at hy; done)
    | (simp only [Option.some.injEq] at hx; omega)

/-- § 4 Abs 1 „zwölfmal jährlich“: der Jahresbetrag ist zwölfmal der Monatsbetrag. -/
def jahresbetragCent (monate : Nat) : Option Nat :=
  (monatsbetragCent monate).map (fun c => 12 * c)

/-- **Beispiel (sechs Jahre Gefangenschaft):** 72 Monate, 43 Euro im Monat, 516 Euro im Jahr. -/
theorem jahresbetrag_beispiel : jahresbetragCent 72 = some 51600 := by
  decide

/-- § 5 KGEG: Die Leistung gebührt von dem Monat der Antragstellung an bis zum Ende des Monats, in dem der Berechtigte stirbt.
Monatsnummern sind fortlaufend (Jahr · 12 + Monat). `todesMonat = none`: der Berechtigte lebt noch. -/
def gebuehrtIm (antragsMonat : Nat) (todesMonat : Option Nat) (monat : Nat) : Bool :=
  decide (antragsMonat ≤ monat) && (match todesMonat with
    | none => true
    | some t => decide (monat ≤ t))

/-- **Satz (Bezug genau im Zeitraum, § 5, ausgewiesen: entfaltet `gebuehrtIm`):** Die Leistung gebührt in einem Monat genau dann, wenn er nicht vor dem Antragsmonat
und nicht nach dem Sterbemonat liegt. -/
theorem bezug_genau (a m : Nat) (t : Nat) :
    gebuehrtIm a (some t) m = true ↔ a ≤ m ∧ m ≤ t := by
  simp [gebuehrtIm]

/-- **Satz (Bezug ohne Sterbemonat, ausgewiesen):** Dann gebührt die Leistung ab dem Antragsmonat. -/
theorem bezug_lebend (a m : Nat) : gebuehrtIm a none m = true ↔ a ≤ m := by
  simp [gebuehrtIm]

/-- **Beispiel (Randfälle des Bezugs):** Antrag im Monat 100, Tod im Monat 105: der Monat davor und der Monat danach nicht, die beiden
Randmonate ja. -/
theorem bezug_grenzen :
    gebuehrtIm 100 (some 105) 99 = false ∧ gebuehrtIm 100 (some 105) 100 = true ∧
    gebuehrtIm 100 (some 105) 105 = true ∧ gebuehrtIm 100 (some 105) 106 = false := by
  decide

/-- **Beispiel (lebt noch):** Ohne Sterbemonat gebührt die Leistung ab dem Antragsmonat weiter. -/
example : gebuehrtIm 100 none 1000 = true := by
  decide

/-! ## Die allgemeinen Sätze an Monaten -/

example : (1750 : Nat) ≤ 3400 := monatsbetrag_monoton (a := 3) (b := 48) (by decide) (by decide) (by decide)
example : gebuehrtIm 100 (some 105) 103 = true := (bezug_genau 100 103 105).mpr (by decide)
example : gebuehrtIm 100 none 101 = true := (bezug_lebend 100 101).mpr (by decide)

end AustrianLawLean.KGEG.Hoehe
