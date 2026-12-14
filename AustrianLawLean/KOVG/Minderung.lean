/-!
# Minderung der Erwerbsfähigkeit und Beschädigtenrente: §§ 7 und 9 KOVG 1957

Fassung: RIS, geltende Fassung am 14. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 7 (`NOR40094967`, seit 1. 1. 2008), § 9 (`NOR40094968`, seit 1. 1. 2008). Quelle aller
Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 7 Abs 1 KOVG:** „Der Beschädigte hat Anspruch auf Beschädigtenrente, wenn und insolange seine Erwerbsfähigkeit
  infolge der Dienstbeschädigung um mindestens 20 v.H. vermindert ist.“
* **§ 9 Abs 1 KOVG:** „Die Minderung der Erwerbsfähigkeit wird nach durch zehn teilbaren Hundertsätzen festgestellt, die
  Durchschnittssätze darstellen. Eine um fünf geringere Minderung der Erwerbsfähigkeit wird von ihnen mitumfaßt. Dies gilt
  nicht für den Anspruch auf Grundrente entsprechend einer Minderung der Erwerbsfähigkeit von 20 v.H..“
* **§ 9 Abs 2 KOVG:** „Beschädigte mit einer Minderung der Erwerbsfähigkeit von 50 v. H. oder darüber heißen
  Schwerbeschädigte. Als erwerbsunfähig gelten Schwerbeschädigte mit einer Minderung der Erwerbsfähigkeit von 90 v. H.
  und 100 v. H.“

## Rechtsprechung

* **VwGH 2001/09/0097** (ECLI:AT:VWGH:2002:2001090097.X02, 14. 11. 2002), Rechtssatz zu § 9 Abs 1: „Eine um fünf v.H.
  geringere MdE wird von ihnen mitumfasst, was nichts anderes bedeutet, als dass die Richtsätze der MdE in Schritten von
  unter 10 Prozent grundsätzlich aufzurunden sind.“ Dieser Satz geht über den Wortlaut hinaus (er spricht vom Aufrunden
  in Schritten unter zehn Prozent), das Modell folgt ihm nicht vollständig, siehe `mitumfasst` und die Spannung unten.

## Spannungen

### Zwischenwerte der Einschätzung: nur fünf unter einer Stufe, oder jeder Wert bis zur Stufe?

**Art:** Höchstgericht

**Wortlaut:** § 9 Abs 1 KOVG: „Eine um fünf geringere Minderung der Erwerbsfähigkeit wird von ihnen mitumfaßt.“
(RIS, `NOR40094968`)

**Rechtsprechung:** VwGH 2001/09/0097 (ECLI:AT:VWGH:2002:2001090097.X02): die Richtsätze seien „in Schritten von
unter 10 Prozent grundsätzlich aufzurunden“.

**Modell:** Die Lesart des Wortlauts: nur der Wert genau fünf unter einer Stufe wird ihr zugeordnet (`mitumfasst 15 = some 20`).
Alle anderen Zwischenwerte sind `none`, nicht „aufgerundet“. Wo der VwGH weiter geht, fällt das Modell nicht
zusammen (`mitumfasst 12 = none`; der Satz des VwGH könnte 12 auf 20 aufrunden, der Wortlaut sagt dazu nichts).

## Befunde

* **Die Grundrente kennt eine Ausnahme von der Stufenregel (`grundrente_nicht_mitumfasst`):** Eine Minderung von 15 vH
  gilt nach § 9 Abs 1 als 20 vH, aber nicht für den Anspruch auf Grundrente. Die Rentenschwelle des § 7 Abs 1 (`rentenAnspruch`)
  liegt bei den Rohwerten: 19 vH gibt keinen Anspruch, 20 vH schon, auch wenn 15 vH als Stufe 20 gilt.
* **Schwerbeschädigt schon bei 45 vH (Stufe 50):** Der Rohwert 45 vH wird als Stufe 50 mitumfasst und ist damit
  schwerbeschädigt (`schwerbeschaedigt_45`), der Rohwert 35 vH nicht (`schwerbeschaedigt_35`). Die Grenze liegt also
  bei der Stufe, nicht bei einem festen Rohwert.
* **Monotonie der Rentenschwelle (`rentenAnspruch_mono`):** Wer bei einem Rohwert Anspruch hat, hat ihn bei jedem höheren Wert.

**Annahme** (1): Die Einschätzung ist eine ganze Zahl in vH; die Richtsätze selbst (§ 7 Abs 2 KOVG, Richtsatzverordnung)
sind nicht modelliert und liefern die Werte, die der Aufrufer übergibt.

## Nicht modelliert

* Die Richtsätze und die Einschätzung im Einzelfall (§ 7 Abs 2 KOVG, Richtsatzverordnung), die Berufsschutz-Einschätzung
  nach § 8 KOVG, die Feststellung der Dienstbeschädigung (§§ 1 bis 5, siehe `KOVG/Anspruch.lean`).
* Die zeitliche Begrenzung „wenn und insolange“ des § 7 Abs 1 und die Dauer der Schwerbeschädigung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KOVG.Minderung

/-- § 9 Abs 1 KOVG, Lesart des Wortlauts: Eine Einschätzung ist eine durch zehn teilbare Stufe oder der Wert genau fünf
unter einer Stufe, der ihr „mitumfasst“ ist. Ergebnis: die Stufe. Andere Zwischenwerte sind nicht geregelt (`none`). -/
def mitumfasst (m : Nat) : Option Nat :=
  if m % 10 == 0 then some m
  else if m % 10 == 5 then some (m + 5)
  else none

/-- § 7 Abs 1 KOVG: Anspruch auf Beschädigtenrente ab einer Minderung von 20 vH (Rohwert, ohne Stufenregel). -/
def rentenAnspruch (m : Nat) : Bool := decide (20 ≤ m)

/-- § 9 Abs 2 KOVG: Schwerbeschädigt ab Stufe 50 (Stufe nach `mitumfasst`). `none`, wenn der Wert nicht geregelt ist. -/
def schwerbeschaedigt (m : Nat) : Option Bool := (mitumfasst m).map fun s => decide (50 ≤ s)

/-- § 9 Abs 2 KOVG: Erwerbsunfähig ab Stufe 90. -/
def erwerbsunfaehig (m : Nat) : Option Bool := (mitumfasst m).map fun s => decide (90 ≤ s)

/-! ## Beispiele (Nicht-Leerheit und Grenzen) -/

/-- § 9 Abs 1 Satz 2: Der Wert 15 gilt als 20 (mitumfasst), der Wert 12 ist nicht geregelt. -/
theorem mitumfasst_beispiele : mitumfasst 15 = some 20 ∧ mitumfasst 20 = some 20 ∧ mitumfasst 12 = none := by decide

/-- § 9 Abs 1 Satz 3: Die Grundrente kennt die Mitumfassung bei 20 vH nicht. Der Wert 15 ist Stufe 20, aber ohne Grundrentenanspruch. -/
theorem grundrente_nicht_mitumfasst : mitumfasst 15 = some 20 ∧ rentenAnspruch 15 = false := by decide

/-- § 7 Abs 1 KOVG: Die Grenze bei 20 vH, der letzte Wert ohne und der erste mit Anspruch. -/
theorem rente_grenze : rentenAnspruch 19 = false ∧ rentenAnspruch 20 = true := by decide

/-- § 9 Abs 2 KOVG: Schwerbeschädigt, wenn die Stufe 50 erreicht. Der Rohwert 45 wird Stufe 50, der Rohwert 35 bleibt bei 40. -/
theorem schwerbeschaedigt_45 : schwerbeschaedigt 45 = some true := by decide

theorem schwerbeschaedigt_35 : schwerbeschaedigt 35 = some false := by decide

/-- § 9 Abs 2 KOVG: Erwerbsunfähig erst bei Stufe 90, also 80 vH nicht, 85 vH (Stufe 90) und 90 vH schon. -/
theorem erwerbsunfaehig_grenze :
    erwerbsunfaehig 80 = some false ∧ erwerbsunfaehig 85 = some true ∧ erwerbsunfaehig 90 = some true := by decide

/-- § 9 Abs 2 KOVG, Schwerbeschädigt: 40 vH (Stufe 40) nicht, 45 vH (Stufe 50) schon. -/
theorem schwerbeschaedigt_grenze : schwerbeschaedigt 40 = some false ∧ schwerbeschaedigt 45 = some true := by decide

/-! ## Nicht-trivialer Satz -/

/-- Die Rentenschwelle ist monoton: Wer bei einem Wert Anspruch hat, hat ihn bei jedem höheren Wert.
Ausweisen: das folgt unmittelbar aus `rentenAnspruch` als Schwelle, aber der Satz gilt für alle Werte. -/
theorem rentenAnspruch_mono {m n : Nat} (h : rentenAnspruch m = true) (hmn : m ≤ n) :
    rentenAnspruch n = true := by
  simp only [rentenAnspruch, decide_eq_true_eq] at h ⊢
  omega

end AustrianLawLean.KOVG.Minderung
