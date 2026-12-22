/-!
# Kriegsgefangenenentschädigung: Höhe und Bezugszeitraum (§ 4 Abs 1, § 5 KGEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Kriegsgefangenenentschädigungsgesetz (KGEG), Gesetzesnummer 20001054:
§ 4 (`NOR40190433`, Fassung BGBl. I Nr. 18/2017; deren Inkrafttreten am 1. 1. 2017 nennt § 23 Abs 9), § 5 (`NOR40013646`, seit
1. 1. 2001), § 21 (`NOR40013662`), § 21a (`NOR40028682`, in Kraft seit 1. 1. 2002, § 23 Abs 3). § 4 Abs 2 (Nicht-Einkommen) steht in diesem Modul nur als Hinweis, siehe `## Nicht modelliert`.

Zitate:

* **§ 4 Abs 1:** „Anspruchsberechtigten nach diesem Bundesgesetz gebührt zwölfmal jährlich eine monatliche Geldleistung in Höhe von
  17,50 Euro, sofern die Gefangenschaft im Sinne des § 1 mindestens drei Monate andauerte, 26,00 Euro, sofern die Gefangenschaft im
  Sinne des § 1 mindestens zwei Jahre andauerte, 34,00 Euro, sofern die Gefangenschaft im Sinne des § 1 mindestens vier Jahre
  andauerte und 43,00 Euro, sofern die Gefangenschaft im Sinne des § 1 mindestens sechs Jahre andauerte.“
* **§ 5:** „Die Leistung gebührt mit Beginn des Monates, in dem der Antrag gestellt wurde, und erlischt mit dem Ende des Monates, in
  dem der Anspruchsberechtigte verstirbt.“

* **§ 21:** „Bringen die im § 1 genannten Personen bis zum 30. Juni 2001 einen Antrag auf Zuerkennung der Leistung nach diesem
  Bundesgesetz ein, ist diese bei Vorliegen der Voraussetzungen, frühestens ab Inkrafttreten dieses Bundesgesetzes, zu erbringen.“
* **§ 21a:** „Bringen die durch das BGBl. I Nr. 40/2002 begünstigten Personen bis zum 31. Dezember 2002 einen Antrag auf Zuerkennung
  der Leistung nach diesem Bundesgesetz ein, ist diese bei Vorliegen der Voraussetzungen, frühestens ab 1. Jänner 2002, zu erbringen.
  Dies gilt auch für Anträge, die vor dem 1. Jänner 2002 eingebracht wurden, unabhängig davon, ob über sie bereits rechtskräftig
  entschieden wurde oder nicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Dauer in vollen Monaten.** Der Text unterscheidet Monate, Jahre und Stufen von Monaten; die Eingabe ist daher die Zahl der
  vollen Monate der Gefangenschaft. Ob ein angebrochener Monat zählt, sagt der Text nicht und ist nicht modelliert.
* **Unter drei Monaten** gewährt § 4 Abs 1 keine Leistung: Die unterste Stufe gilt nur, ‚sofern‘ die Gefangenschaft mindestens drei
  Monate dauerte (Lesart: eine andere Grundlage nennt das Gesetz nicht). Das Modell gibt `none` (kein Betrag), nie `0`.
* **Zeitraum des § 5:** Monatsnummern laufen fortlaufend (Jahr · 12 + Monat). Der Monat der Antragstellung und der Monat des Todes
  zählen mit.
* **Übergangsrecht (§§ 21, 21a):** Ein Antrag bis Juni 2001 wirkt ab Jänner 2001 zurück, ein Antrag der durch BGBl. I Nr. 40/2002
  begünstigten Personen bis Dezember 2002 ab Jänner 2002. Ob jemand zu diesen Personen gehört, ist eine Eingabe.
* **Beträge:** `monatsbetragCent` ist der Betrag der Fassung BGBl. I Nr. 18/2017, gültig ab 1. 1. 2017. Für frühere Monate rechnet das
  Modell keinen Betrag; `gebuehrtIm` sagt nur, ob die Leistung gebührt.

## Befunde

* **Die Stufen sind genau an den Grenzen geschlossen (`stufen_grenzen`):** Mit 2 Monaten gibt es keinen Betrag, mit 3, 23, 24, 47,
  48, 71, 72 Monaten die Beträge der jeweiligen Stufe; der letzte Monat vor einer Stufe hat noch die untere Stufe.
* **Mit längerer Dauer sinkt der Monatsbetrag nie (`monatsbetrag_monoton`):** Ist die Gefangenschaft nicht kürzer, ist der
  Monatsbetrag nicht niedriger. Das gilt zwischen den Stufen, nicht über die Grenze von drei Monaten hinweg, weil es darunter keinen Betrag gibt.
* **Bezug vom Leistungsbeginn bis zum Sterbemonat (`bezug_genau`):** Die Leistung gebührt genau dann, wenn der Monat nicht vor dem
  Leistungsbeginn (`beginnMonat`) und nicht nach dem Sterbemonat liegt; ohne Sterbemonat ab dem Leistungsbeginn (`bezug_lebend`,
  ausgewiesen). Nach den Übergangsfristen ist der Leistungsbeginn der Antragsmonat (`beginn_spaeter_antrag`). Die Randfälle zeigen
  `bezug_grenzen` und `uebergang_grenzen`.

## Rechtsprechung

Abgefragt am 22. 12. 2026 (RIS-Web): Justiz und VwGH zu ‚KGEG §4‘ keine Treffer.

## Nicht modelliert

* § 4 Abs 2: Die Leistung gilt nicht als Einkommen bei Ausgleichszulagen. Das betrifft andere Gesetze; hier nicht geprüft.
* § 21a Satz 2: dass auch über rechtskräftig erledigte Anträge neu zu entscheiden ist (Verfahren).
* § 7 (Ersatz zu Unrecht empfangener Leistungen) und § 6 (Anzeigepflicht innerhalb von vier Wochen): nicht Teil der Höhe.
* § 15 Abs 1 Satz 1 (Leistungen sind durch Antrag geltend zu machen): Der Bezug beginnt nach § 5 mit dem Antragsmonat; ob ein Antrag
  vorliegt, ist eine Tatsache des Aufrufers und nicht geprüft.
* Zahlungen in der Vergangenheit, Valorisierung und Wechsel der Stufe während des Bezugs (der Text nennt die Dauer der Gefangenschaft,
  nicht die Dauer des Bezugs).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 1, § 5 KGEG | `stufen_grenzen`, `monatsbetrag_monoton`, `uebergang_grenzen`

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

/-- §§ 5, 21, 21a KGEG: erster Monat, für den die Leistung gebührt. Monatsnummern sind fortlaufend (Jahr · 12 + Monat).
`begünstigt2002`: die Person ist erst durch BGBl. I Nr. 40/2002 begünstigt. Antrag bis Juni 2001 (§ 21): ab Jänner 2001; Antrag
dieser neuen Personen bis Dezember 2002 (§ 21a): ab Jänner 2002; sonst der Antragsmonat (§ 5). -/
def beginnMonat (antragsMonat : Nat) (begünstigt2002 : Bool) : Nat :=
  if begünstigt2002 then (if antragsMonat ≤ 2002 * 12 + 12 then 2002 * 12 + 1 else antragsMonat)
  else (if antragsMonat ≤ 2001 * 12 + 6 then 2001 * 12 + 1 else antragsMonat)

/-- § 5 KGEG: Die Leistung gebührt vom Leistungsbeginn (`beginnMonat`) bis zum Ende des Monats, in dem der Berechtigte stirbt.
`todesMonat = none`: der Berechtigte lebt noch. -/
def gebuehrtIm (antragsMonat : Nat) (begünstigt2002 : Bool) (todesMonat : Option Nat) (monat : Nat) : Bool :=
  decide (beginnMonat antragsMonat begünstigt2002 ≤ monat) && (match todesMonat with
    | none => true
    | some t => decide (monat ≤ t))

/-- **Satz (Bezug genau im Zeitraum, § 5, ausgewiesen: entfaltet `gebuehrtIm`):** Die Leistung gebührt in einem Monat genau dann,
wenn er nicht vor dem Leistungsbeginn und nicht nach dem Sterbemonat liegt. -/
theorem bezug_genau (a m t : Nat) (b : Bool) :
    gebuehrtIm a b (some t) m = true ↔ beginnMonat a b ≤ m ∧ m ≤ t := by
  simp [gebuehrtIm]

/-- **Satz (Bezug ohne Sterbemonat, ausgewiesen):** Dann gebührt die Leistung ab dem Leistungsbeginn. -/
theorem bezug_lebend (a m : Nat) (b : Bool) : gebuehrtIm a b none m = true ↔ beginnMonat a b ≤ m := by
  simp [gebuehrtIm]

/-- **Satz (Antrag nach den Übergangsfristen, §§ 5, 21, 21a):** Ab Jänner 2003 beginnt die Leistung mit dem Antragsmonat, gleich zu
welcher Gruppe die Person gehört. -/
theorem beginn_spaeter_antrag (a : Nat) (b : Bool) (h : 2002 * 12 + 12 < a) : beginnMonat a b = a := by
  unfold beginnMonat
  cases b
  · have : ¬ a ≤ 2001 * 12 + 6 := by omega
    simp [this]
  · have : ¬ a ≤ 2002 * 12 + 12 := by omega
    simp [this]

/-- **Satz (Übergangsfristen beidseitig, §§ 21, 21a):** Antrag im Juni 2001: ab Jänner 2001; im Juli 2001: ab Juli 2001. Neu
Begünstigte: Antrag im Dezember 2002 oder schon 2001: ab Jänner 2002; im Jänner 2003: ab Jänner 2003. -/
theorem uebergang_grenzen :
    beginnMonat (2001 * 12 + 6) false = 2001 * 12 + 1 ∧ beginnMonat (2001 * 12 + 7) false = 2001 * 12 + 7 ∧
    beginnMonat (2002 * 12 + 12) true = 2002 * 12 + 1 ∧ beginnMonat (2001 * 12 + 3) true = 2002 * 12 + 1 ∧
    beginnMonat (2003 * 12 + 1) true = 2003 * 12 + 1 := by
  decide

/-- **Beispiel (Randfälle des Bezugs):** Antrag im Jänner 2010, Tod im Juni 2010: der Monat davor und der Monat danach nicht, die beiden
Randmonate ja. -/
theorem bezug_grenzen :
    gebuehrtIm (2010 * 12 + 1) false (some (2010 * 12 + 6)) (2009 * 12 + 12) = false ∧
    gebuehrtIm (2010 * 12 + 1) false (some (2010 * 12 + 6)) (2010 * 12 + 1) = true ∧
    gebuehrtIm (2010 * 12 + 1) false (some (2010 * 12 + 6)) (2010 * 12 + 6) = true ∧
    gebuehrtIm (2010 * 12 + 1) false (some (2010 * 12 + 6)) (2010 * 12 + 7) = false := by
  decide

/-- **Beispiel (Antrag im Juni 2001, § 21):** Schon der Jänner 2001 gebührt, der Dezember 2000 nicht. -/
example : gebuehrtIm (2001 * 12 + 6) false none (2001 * 12 + 1) = true ∧
    gebuehrtIm (2001 * 12 + 6) false none (2000 * 12 + 12) = false := by
  decide

/-- **Beispiel (neu Begünstigte, § 21a):** Antrag im Juni 2002: ab Jänner 2002, der Dezember 2001 nicht. -/
example : gebuehrtIm (2002 * 12 + 6) true none (2002 * 12 + 1) = true ∧
    gebuehrtIm (2002 * 12 + 6) true none (2001 * 12 + 12) = false := by
  decide

/-- **Beispiel (lebt noch):** Ohne Sterbemonat gebührt die Leistung ab dem Antragsmonat weiter. -/
example : gebuehrtIm (2010 * 12 + 1) false none (2026 * 12 + 12) = true := by
  decide

/-! ## Die allgemeinen Sätze an Monaten -/

example : (1750 : Nat) ≤ 3400 := monatsbetrag_monoton (a := 3) (b := 48) (by decide) (by decide) (by decide)
example : gebuehrtIm (2010 * 12 + 1) false (some (2010 * 12 + 6)) (2010 * 12 + 3) = true :=
  (bezug_genau _ _ _ _).mpr (by decide)
example : gebuehrtIm (2010 * 12 + 1) false none (2010 * 12 + 2) = true := (bezug_lebend _ _ _).mpr (by decide)
example : beginnMonat (2010 * 12 + 1) true = 2010 * 12 + 1 := beginn_spaeter_antrag _ _ (by decide)

end AustrianLawLean.KGEG.Hoehe
